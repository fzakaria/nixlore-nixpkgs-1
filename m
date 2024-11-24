From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] suricata: move to pkgs/by-name
Date: Sun, 24 Nov 2024 08:32:10 +0000
Message-ID: <358644.patch.efb66063948e@nixpkgs.nixlore.dev>
In-Reply-To: <358644@nixpkgs.nixlore.dev>
References: <358644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358644/commits/efb66063948e59ddda328c45396937df32eda851
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74a650ef9ca05c0ee487691d1e9382ea121bd787)
---
 .../ids/suricata/bpf_stubs_workaround.patch   |  19 --
 .../networking/ids/suricata/default.nix       | 163 ------------------
 .../su/suricata/bpf_stubs_workaround.patch    |  19 ++
 pkgs/by-name/su/suricata/package.nix          | 163 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 182 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/applications/networking/ids/suricata/bpf_stubs_workaround.patch
 delete mode 100644 pkgs/applications/networking/ids/suricata/default.nix
 create mode 100644 pkgs/by-name/su/suricata/bpf_stubs_workaround.patch
 create mode 100644 pkgs/by-name/su/suricata/package.nix

diff --git a/pkgs/applications/networking/ids/suricata/bpf_stubs_workaround.patch b/pkgs/applications/networking/ids/suricata/bpf_stubs_workaround.patch
deleted file mode 100644
index d4e8c95fea22..000000000000
--- a/pkgs/applications/networking/ids/suricata/bpf_stubs_workaround.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-*** suricata-5.0.0/ebpf/Makefile.in	2019-10-16 22:39:13.174649416 +0200
---- suricata-5.0.0/ebpf/Makefile.in.fixed	2019-10-16 22:38:41.822201802 +0200
-***************
-*** 527,533 ****
-  @BUILD_EBPF_TRUE@$(BPF_TARGETS): %.bpf: %.c
-  #      From C-code to LLVM-IR format suffix .ll (clang -S -emit-llvm)
-  @BUILD_EBPF_TRUE@	${CLANG} -Wall $(BPF_CFLAGS) -O2 \
-! @BUILD_EBPF_TRUE@		-I/usr/include/$(build_cpu)-$(build_os)/ \
-  @BUILD_EBPF_TRUE@		-D__KERNEL__ -D__ASM_SYSREG_H \
-  @BUILD_EBPF_TRUE@		-target bpf -S -emit-llvm $< -o ${@:.bpf=.ll}
-  #      From LLVM-IR to BPF-bytecode in ELF-obj file
---- 527,533 ----
-  @BUILD_EBPF_TRUE@$(BPF_TARGETS): %.bpf: %.c
-  #      From C-code to LLVM-IR format suffix .ll (clang -S -emit-llvm)
-  @BUILD_EBPF_TRUE@	${CLANG} -Wall $(BPF_CFLAGS) -O2 \
-! @BUILD_EBPF_TRUE@		-idirafter ../bpf_stubs_workaround \
-  @BUILD_EBPF_TRUE@		-D__KERNEL__ -D__ASM_SYSREG_H \
-  @BUILD_EBPF_TRUE@		-target bpf -S -emit-llvm $< -o ${@:.bpf=.ll}
-  #      From LLVM-IR to BPF-bytecode in ELF-obj file
diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
deleted file mode 100644
index f06ab310d04f..000000000000
--- a/pkgs/applications/networking/ids/suricata/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, clang
-, llvm
-, pkg-config
-, makeWrapper
-, elfutils
-, file
-, hyperscan
-, jansson
-, libbpf_0
-, libcap_ng
-, libevent
-, libmaxminddb
-, libnet
-, libnetfilter_log
-, libnetfilter_queue
-, libnfnetlink
-, libpcap
-, libyaml
-, luajit
-, lz4
-, nspr
-, pcre2
-, python3
-, zlib
-, redisSupport ? true, redis, hiredis
-, rustSupport ? true, rustc, cargo
-}: let
-  libmagic = file;
-  hyperscanSupport = stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";
-in
-stdenv.mkDerivation rec {
-  pname = "suricata";
-  version = "7.0.7";
-
-  src = fetchurl {
-    url = "https://www.openinfosecfoundation.org/download/${pname}-${version}.tar.gz";
-    hash = "sha256-JtCjYZTVMID8iwm5mbK1qDxASfQK0H72rmnHIlpyi4Y=";
-  };
-
-  nativeBuildInputs = [
-    clang
-    llvm
-    makeWrapper
-    pkg-config
-  ]
-  ++ lib.optionals rustSupport [ rustc cargo ]
-  ;
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pyyaml
-  ];
-
-  buildInputs = [
-    elfutils
-    jansson
-    libbpf_0
-    libcap_ng
-    libevent
-    libmagic
-    libmaxminddb
-    libnet
-    libnetfilter_log
-    libnetfilter_queue
-    libnfnetlink
-    libpcap
-    libyaml
-    luajit
-    lz4
-    nspr
-    pcre2
-    python3
-    zlib
-  ]
-  ++ lib.optional hyperscanSupport hyperscan
-  ++ lib.optionals redisSupport [ redis hiredis ]
-  ;
-
-  enableParallelBuilding = true;
-
-  patches = lib.optional stdenv.hostPlatform.is64bit ./bpf_stubs_workaround.patch;
-
-  postPatch = ''
-    substituteInPlace ./configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
-    substituteInPlace ./libhtp/configure \
-      --replace "/usr/bin/file" "${file}/bin/file"
-
-    mkdir -p bpf_stubs_workaround/gnu
-    touch bpf_stubs_workaround/gnu/stubs-32.h
-  '';
-
-  configureFlags = [
-    "--disable-gccmarch-native"
-    "--enable-af-packet"
-    "--enable-ebpf"
-    "--enable-ebpf-build"
-    "--enable-gccprotect"
-    "--enable-geoip"
-    "--enable-luajit"
-    "--enable-nflog"
-    "--enable-nfqueue"
-    "--enable-pie"
-    "--enable-python"
-    "--enable-unix-socket"
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--with-libnet-includes=${libnet}/include"
-    "--with-libnet-libraries=${libnet}/lib"
-  ]
-  ++ lib.optionals hyperscanSupport [
-    "--with-libhs-includes=${hyperscan.dev}/include/hs"
-    "--with-libhs-libraries=${hyperscan}/lib"
-  ]
-  ++ lib.optional redisSupport "--enable-hiredis"
-  ++ lib.optionals rustSupport [
-    "--enable-rust"
-    "--enable-rust-experimental"
-  ];
-
-  postConfigure = ''
-    # Avoid unintended clousure growth.
-    sed -i 's|${builtins.storeDir}/\(.\{8\}\)[^-]*-|${builtins.storeDir}/\1...-|g' ./src/build-info.h
-  '';
-
-  # zerocallusedregs interferes during BPF compilation; TODO: perhaps improve
-  hardeningDisable = [ "stackprotector" "zerocallusedregs" ];
-
-  doCheck = true;
-
-  installFlags = [
-    "e_datadir=\${TMPDIR}"
-    "e_localstatedir=\${TMPDIR}"
-    "e_logdir=\${TMPDIR}"
-    "e_logcertsdir=\${TMPDIR}"
-    "e_logfilesdir=\${TMPDIR}"
-    "e_rundir=\${TMPDIR}"
-    "e_sysconfdir=\${out}/etc/suricata"
-    "e_sysconfrulesdir=\${out}/etc/suricata/rules"
-    "localstatedir=\${TMPDIR}"
-    "runstatedir=\${TMPDIR}"
-    "sysconfdir=\${out}/etc"
-  ];
-
-  installTargets = [ "install" "install-conf" ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/suricatasc" \
-      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")
-    substituteInPlace "$out/etc/suricata/suricata.yaml" \
-      --replace "/etc/suricata" "$out/etc/suricata"
-  '';
-
-  meta = with lib; {
-    description = "Free and open source, mature, fast and robust network threat detection engine";
-    homepage = "https://suricata.io";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ magenbluten ];
-  };
-}
diff --git a/pkgs/by-name/su/suricata/bpf_stubs_workaround.patch b/pkgs/by-name/su/suricata/bpf_stubs_workaround.patch
new file mode 100644
index 000000000000..d4e8c95fea22
--- /dev/null
+++ b/pkgs/by-name/su/suricata/bpf_stubs_workaround.patch
@@ -0,0 +1,19 @@
+*** suricata-5.0.0/ebpf/Makefile.in	2019-10-16 22:39:13.174649416 +0200
+--- suricata-5.0.0/ebpf/Makefile.in.fixed	2019-10-16 22:38:41.822201802 +0200
+***************
+*** 527,533 ****
+  @BUILD_EBPF_TRUE@$(BPF_TARGETS): %.bpf: %.c
+  #      From C-code to LLVM-IR format suffix .ll (clang -S -emit-llvm)
+  @BUILD_EBPF_TRUE@	${CLANG} -Wall $(BPF_CFLAGS) -O2 \
+! @BUILD_EBPF_TRUE@		-I/usr/include/$(build_cpu)-$(build_os)/ \
+  @BUILD_EBPF_TRUE@		-D__KERNEL__ -D__ASM_SYSREG_H \
+  @BUILD_EBPF_TRUE@		-target bpf -S -emit-llvm $< -o ${@:.bpf=.ll}
+  #      From LLVM-IR to BPF-bytecode in ELF-obj file
+--- 527,533 ----
+  @BUILD_EBPF_TRUE@$(BPF_TARGETS): %.bpf: %.c
+  #      From C-code to LLVM-IR format suffix .ll (clang -S -emit-llvm)
+  @BUILD_EBPF_TRUE@	${CLANG} -Wall $(BPF_CFLAGS) -O2 \
+! @BUILD_EBPF_TRUE@		-idirafter ../bpf_stubs_workaround \
+  @BUILD_EBPF_TRUE@		-D__KERNEL__ -D__ASM_SYSREG_H \
+  @BUILD_EBPF_TRUE@		-target bpf -S -emit-llvm $< -o ${@:.bpf=.ll}
+  #      From LLVM-IR to BPF-bytecode in ELF-obj file
diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
new file mode 100644
index 000000000000..f06ab310d04f
--- /dev/null
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -0,0 +1,163 @@
+{ stdenv
+, lib
+, fetchurl
+, clang
+, llvm
+, pkg-config
+, makeWrapper
+, elfutils
+, file
+, hyperscan
+, jansson
+, libbpf_0
+, libcap_ng
+, libevent
+, libmaxminddb
+, libnet
+, libnetfilter_log
+, libnetfilter_queue
+, libnfnetlink
+, libpcap
+, libyaml
+, luajit
+, lz4
+, nspr
+, pcre2
+, python3
+, zlib
+, redisSupport ? true, redis, hiredis
+, rustSupport ? true, rustc, cargo
+}: let
+  libmagic = file;
+  hyperscanSupport = stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";
+in
+stdenv.mkDerivation rec {
+  pname = "suricata";
+  version = "7.0.7";
+
+  src = fetchurl {
+    url = "https://www.openinfosecfoundation.org/download/${pname}-${version}.tar.gz";
+    hash = "sha256-JtCjYZTVMID8iwm5mbK1qDxASfQK0H72rmnHIlpyi4Y=";
+  };
+
+  nativeBuildInputs = [
+    clang
+    llvm
+    makeWrapper
+    pkg-config
+  ]
+  ++ lib.optionals rustSupport [ rustc cargo ]
+  ;
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pyyaml
+  ];
+
+  buildInputs = [
+    elfutils
+    jansson
+    libbpf_0
+    libcap_ng
+    libevent
+    libmagic
+    libmaxminddb
+    libnet
+    libnetfilter_log
+    libnetfilter_queue
+    libnfnetlink
+    libpcap
+    libyaml
+    luajit
+    lz4
+    nspr
+    pcre2
+    python3
+    zlib
+  ]
+  ++ lib.optional hyperscanSupport hyperscan
+  ++ lib.optionals redisSupport [ redis hiredis ]
+  ;
+
+  enableParallelBuilding = true;
+
+  patches = lib.optional stdenv.hostPlatform.is64bit ./bpf_stubs_workaround.patch;
+
+  postPatch = ''
+    substituteInPlace ./configure \
+      --replace "/usr/bin/file" "${file}/bin/file"
+    substituteInPlace ./libhtp/configure \
+      --replace "/usr/bin/file" "${file}/bin/file"
+
+    mkdir -p bpf_stubs_workaround/gnu
+    touch bpf_stubs_workaround/gnu/stubs-32.h
+  '';
+
+  configureFlags = [
+    "--disable-gccmarch-native"
+    "--enable-af-packet"
+    "--enable-ebpf"
+    "--enable-ebpf-build"
+    "--enable-gccprotect"
+    "--enable-geoip"
+    "--enable-luajit"
+    "--enable-nflog"
+    "--enable-nfqueue"
+    "--enable-pie"
+    "--enable-python"
+    "--enable-unix-socket"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--with-libnet-includes=${libnet}/include"
+    "--with-libnet-libraries=${libnet}/lib"
+  ]
+  ++ lib.optionals hyperscanSupport [
+    "--with-libhs-includes=${hyperscan.dev}/include/hs"
+    "--with-libhs-libraries=${hyperscan}/lib"
+  ]
+  ++ lib.optional redisSupport "--enable-hiredis"
+  ++ lib.optionals rustSupport [
+    "--enable-rust"
+    "--enable-rust-experimental"
+  ];
+
+  postConfigure = ''
+    # Avoid unintended clousure growth.
+    sed -i 's|${builtins.storeDir}/\(.\{8\}\)[^-]*-|${builtins.storeDir}/\1...-|g' ./src/build-info.h
+  '';
+
+  # zerocallusedregs interferes during BPF compilation; TODO: perhaps improve
+  hardeningDisable = [ "stackprotector" "zerocallusedregs" ];
+
+  doCheck = true;
+
+  installFlags = [
+    "e_datadir=\${TMPDIR}"
+    "e_localstatedir=\${TMPDIR}"
+    "e_logdir=\${TMPDIR}"
+    "e_logcertsdir=\${TMPDIR}"
+    "e_logfilesdir=\${TMPDIR}"
+    "e_rundir=\${TMPDIR}"
+    "e_sysconfdir=\${out}/etc/suricata"
+    "e_sysconfrulesdir=\${out}/etc/suricata/rules"
+    "localstatedir=\${TMPDIR}"
+    "runstatedir=\${TMPDIR}"
+    "sysconfdir=\${out}/etc"
+  ];
+
+  installTargets = [ "install" "install-conf" ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/suricatasc" \
+      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")
+    substituteInPlace "$out/etc/suricata/suricata.yaml" \
+      --replace "/etc/suricata" "$out/etc/suricata"
+  '';
+
+  meta = with lib; {
+    description = "Free and open source, mature, fast and robust network threat detection engine";
+    homepage = "https://suricata.io";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ magenbluten ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 153c209c6dcf..624fd51048e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5350,8 +5350,6 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
-  suricata = callPackage ../applications/networking/ids/suricata { };
-
   softhsm = callPackage ../tools/security/softhsm {
     inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) Security;
