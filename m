From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tor: move to by-name
Date: Mon, 23 Jun 2025 12:09:28 +0000
Message-ID: <419239.patch.60a6246f2bb3@nixpkgs.nixlore.dev>
In-Reply-To: <419239@nixpkgs.nixlore.dev>
References: <419239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419239/commits/60a6246f2bb3872134366088cfba3170ef4f86f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tor/disable-monotonic-timer-tests.patch   |  48 +++++
 pkgs/by-name/to/tor/package.nix               | 164 ++++++++++++++++++
 pkgs/by-name/to/tor/update.nix                |  73 ++++++++
 pkgs/tools/security/tor/default.nix           | 164 ------------------
 .../tor/disable-monotonic-timer-tests.patch   |  48 -----
 pkgs/tools/security/tor/update.nix            |  73 --------
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 285 insertions(+), 287 deletions(-)
 create mode 100644 pkgs/by-name/to/tor/disable-monotonic-timer-tests.patch
 create mode 100644 pkgs/by-name/to/tor/package.nix
 create mode 100644 pkgs/by-name/to/tor/update.nix
 delete mode 100644 pkgs/tools/security/tor/default.nix
 delete mode 100644 pkgs/tools/security/tor/disable-monotonic-timer-tests.patch
 delete mode 100644 pkgs/tools/security/tor/update.nix

diff --git a/pkgs/by-name/to/tor/disable-monotonic-timer-tests.patch b/pkgs/by-name/to/tor/disable-monotonic-timer-tests.patch
new file mode 100644
index 000000000000..bb124c394f25
--- /dev/null
+++ b/pkgs/by-name/to/tor/disable-monotonic-timer-tests.patch
@@ -0,0 +1,48 @@
+diff --git a/src/test/test_util.c b/src/test/test_util.c
+index 0d86a5ab5..e93c6ba89 100644
+--- a/src/test/test_util.c
++++ b/src/test/test_util.c
+@@ -6490,13 +6490,9 @@ test_util_monotonic_time(void *arg)
+   /* We need to be a little careful here since we don't know the system load.
+    */
+   tt_i64_op(monotime_diff_msec(&mt1, &mt2), OP_GE, 175);
+-  tt_i64_op(monotime_diff_msec(&mt1, &mt2), OP_LT, 1000);
+   tt_i64_op(monotime_coarse_diff_msec(&mtc1, &mtc2), OP_GE, 125);
+-  tt_i64_op(monotime_coarse_diff_msec(&mtc1, &mtc2), OP_LT, 1000);
+   tt_u64_op(nsec2-nsec1, OP_GE, 175000000);
+-  tt_u64_op(nsec2-nsec1, OP_LT, 1000000000);
+   tt_u64_op(nsecc2-nsecc1, OP_GE, 125000000);
+-  tt_u64_op(nsecc2-nsecc1, OP_LT, 1000000000);
+ 
+   tt_u64_op(msec1, OP_GE, nsec1 / 1000000);
+   tt_u64_op(usec1, OP_GE, nsec1 / 1000);
+@@ -6509,8 +6509,6 @@ test_util_monotonic_time(void *arg)
+ 
+   uint64_t coarse_stamp_diff =
+     monotime_coarse_stamp_units_to_approx_msec(stamp2-stamp1);
+-  tt_u64_op(coarse_stamp_diff, OP_GE, 120);
+-  tt_u64_op(coarse_stamp_diff, OP_LE, 1200);
+ 
+   {
+     uint64_t units = monotime_msec_to_approx_coarse_stamp_units(5000);
+@@ -6515,8 +6515,8 @@ test_util_monotonic_time(void *arg)
+   {
+     uint64_t units = monotime_msec_to_approx_coarse_stamp_units(5000);
+     uint64_t ms = monotime_coarse_stamp_units_to_approx_msec(units);
+-    tt_u64_op(ms, OP_GE, 4950);
+-    tt_u64_op(ms, OP_LT, 5050);
++    tt_u64_op(ms, OP_GE, 4000);
++    tt_u64_op(ms, OP_LT, 6000);
+   }
+ 
+  done:
+@@ -6640,9 +6640,6 @@ test_util_monotonic_time_add_msec(void *arg)
+   monotime_coarse_add_msec(&ct2, &ct1, 1337);
+   tt_i64_op(monotime_diff_msec(&t1, &t2), OP_EQ, 1337);
+   tt_i64_op(monotime_coarse_diff_msec(&ct1, &ct2), OP_EQ, 1337);
+-  // The 32-bit variant must be within 1% of the regular one.
+-  tt_int_op(monotime_coarse_diff_msec32_(&ct1, &ct2), OP_GT, 1323);
+-  tt_int_op(monotime_coarse_diff_msec32_(&ct1, &ct2), OP_LT, 1350);
+ 
+   /* Add 1337 msec twice more; make sure that any second rollover issues
+    * worked. */
diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
new file mode 100644
index 000000000000..18aabfcd33c4
--- /dev/null
+++ b/pkgs/by-name/to/tor/package.nix
@@ -0,0 +1,164 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libevent,
+  openssl,
+  zlib,
+  torsocks,
+  libseccomp,
+  systemd,
+  libcap,
+  xz,
+  zstd,
+  scrypt,
+  nixosTests,
+  writeShellScript,
+
+  # for update.nix
+  writeScript,
+  common-updater-scripts,
+  bash,
+  coreutils,
+  curl,
+  gnugrep,
+  gnupg,
+  gnused,
+  nix,
+}:
+let
+  tor-client-auth-gen = writeShellScript "tor-client-auth-gen" ''
+    PATH="${
+      lib.makeBinPath [
+        coreutils
+        gnugrep
+        openssl
+      ]
+    }"
+    pem="$(openssl genpkey -algorithm x25519)"
+
+    printf private_key=descriptor:x25519:
+    echo "$pem" | grep -v " PRIVATE KEY" |
+    base64 -d | tail --bytes=32 | base32 | tr -d =
+
+    printf public_key=descriptor:x25519:
+    echo "$pem" | openssl pkey -in /dev/stdin -pubout |
+    grep -v " PUBLIC KEY" |
+    base64 -d | tail --bytes=32 | base32 | tr -d =
+  '';
+in
+stdenv.mkDerivation rec {
+  pname = "tor";
+  version = "0.4.8.17";
+
+  src = fetchurl {
+    url = "https://dist.torproject.org/${pname}-${version}.tar.gz";
+    sha256 = "sha256-ebRyXh1LiHueaP0JsNIkN3fVzjzUceU4WDvPb52M21Y=";
+  };
+
+  outputs = [
+    "out"
+    "geoip"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [
+      libevent
+      openssl
+      zlib
+      xz
+      zstd
+      scrypt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libseccomp
+      systemd
+      libcap
+    ];
+
+  patches = [ ./disable-monotonic-timer-tests.patch ];
+
+  configureFlags =
+    # allow inclusion of GPL-licensed code (needed for Proof of Work defense for onion services)
+    # for more details see
+    # https://gitlab.torproject.org/tpo/onion-services/onion-support/-/wikis/Documentation/PoW-FAQ#compiling-c-tor-with-the-pow-defense
+    [ "--enable-gpl" ]
+    ++
+      # cross compiles correctly but needs the following
+      lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "--disable-tool-name-check" ]
+    ++
+      # sandbox is broken on aarch64-linux https://gitlab.torproject.org/tpo/core/tor/-/issues/40599
+      lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+        "--disable-seccomp"
+      ];
+
+  NIX_CFLAGS_LINK = lib.optionalString stdenv.cc.isGNU "-lgcc_s";
+
+  postPatch = ''
+    substituteInPlace contrib/client-tools/torify \
+      --replace 'pathfind torsocks' true          \
+      --replace 'exec torsocks' 'exec ${torsocks}/bin/torsocks'
+
+    patchShebangs ./scripts/maint/checkShellScripts.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  # disable tests on linux aarch32
+  # https://gitlab.torproject.org/tpo/core/tor/-/issues/40912
+  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32);
+
+  postInstall = ''
+    mkdir -p $geoip/share/tor
+    mv $out/share/tor/geoip{,6} $geoip/share/tor
+    rm -rf $out/share/tor
+    ln -s ${tor-client-auth-gen} $out/bin/tor-client-auth-gen
+  '';
+
+  passthru = {
+    tests.tor = nixosTests.tor;
+    updateScript = import ./update.nix {
+      inherit lib;
+      inherit
+        writeScript
+        common-updater-scripts
+        bash
+        coreutils
+        curl
+        gnupg
+        gnugrep
+        gnused
+        nix
+        ;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://www.torproject.org/";
+    description = "Anonymizing overlay network";
+
+    longDescription = ''
+      Tor helps improve your privacy by bouncing your communications around a
+      network of relays run by volunteers all around the world: it makes it
+      harder for somebody watching your Internet connection to learn what sites
+      you visit, and makes it harder for the sites you visit to track you. Tor
+      works with many of your existing applications, including web browsers,
+      instant messaging clients, remote login, and other applications based on
+      the TCP protocol.
+    '';
+
+    license = with licenses; [
+      bsd3
+      gpl3Only
+    ];
+
+    maintainers = with maintainers; [
+      thoughtpolice
+      joachifm
+      prusnak
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/to/tor/update.nix b/pkgs/by-name/to/tor/update.nix
new file mode 100644
index 000000000000..c1eaa3c1c148
--- /dev/null
+++ b/pkgs/by-name/to/tor/update.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  writeScript,
+  common-updater-scripts,
+  bash,
+  coreutils,
+  curl,
+  gnugrep,
+  gnupg,
+  gnused,
+  nix,
+}:
+
+let
+  downloadPageUrl = "https://dist.torproject.org";
+
+  # See https://support.torproject.org/little-t-tor/#fetching-the-tor-developers-key
+  signingKeys = [
+    "514102454D0A87DB0767A1EBBE6A0531C18A9179" # Alexander Færøy
+    "B74417EDDF22AC9F9E90F49142E86A2A11F48D36" # David Goulet
+    "2133BC600AB133E1D826D173FE43009C4607B1FB" # Nick Mathewson
+  ];
+in
+
+writeScript "update-tor" ''
+  #! ${bash}/bin/bash
+
+  set -eu -o pipefail
+
+  export PATH=${
+    lib.makeBinPath [
+      common-updater-scripts
+      coreutils
+      curl
+      gnugrep
+      gnupg
+      gnused
+      nix
+    ]
+  }
+
+  srcBase=$(curl -L --list-only -- "${downloadPageUrl}" \
+    | grep -Eo 'tor-([[:digit:]]+\.?)+\.tar\.gz' \
+    | sort -Vu \
+    | tail -n1)
+  srcFile=$srcBase
+  srcUrl=${downloadPageUrl}/$srcBase
+
+  srcName=''${srcBase/.tar.gz/}
+  srcVers=(''${srcName//-/ })
+  version=''${srcVers[1]}
+
+  checksumUrl=$srcUrl.sha256sum
+  checksumFile=''${checksumUrl##*/}
+
+  sigUrl=$checksumUrl.asc
+  sigFile=''${sigUrl##*/}
+
+  # upstream does not support byte ranges ...
+  [[ -e "$srcFile" ]] || curl -L -o "$srcFile" -- "$srcUrl"
+  [[ -e "$checksumFile" ]] || curl -L -o "$checksumFile" -- "$checksumUrl"
+  [[ -e "$sigFile" ]] || curl -L -o "$sigFile" -- "$sigUrl"
+
+  export GNUPGHOME=$PWD/gnupg
+  mkdir -m 700 -p "$GNUPGHOME"
+
+  gpg --batch --recv-keys ${lib.concatStringsSep " " (map (x: "'${x}'") signingKeys)}
+  gpg --batch --verify "$sigFile" "$checksumFile"
+
+  sha256sum -c "$checksumFile"
+
+  update-source-version tor "$version" "$(cut -d ' ' "$checksumFile")"
+''
diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
deleted file mode 100644
index 18aabfcd33c4..000000000000
--- a/pkgs/tools/security/tor/default.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libevent,
-  openssl,
-  zlib,
-  torsocks,
-  libseccomp,
-  systemd,
-  libcap,
-  xz,
-  zstd,
-  scrypt,
-  nixosTests,
-  writeShellScript,
-
-  # for update.nix
-  writeScript,
-  common-updater-scripts,
-  bash,
-  coreutils,
-  curl,
-  gnugrep,
-  gnupg,
-  gnused,
-  nix,
-}:
-let
-  tor-client-auth-gen = writeShellScript "tor-client-auth-gen" ''
-    PATH="${
-      lib.makeBinPath [
-        coreutils
-        gnugrep
-        openssl
-      ]
-    }"
-    pem="$(openssl genpkey -algorithm x25519)"
-
-    printf private_key=descriptor:x25519:
-    echo "$pem" | grep -v " PRIVATE KEY" |
-    base64 -d | tail --bytes=32 | base32 | tr -d =
-
-    printf public_key=descriptor:x25519:
-    echo "$pem" | openssl pkey -in /dev/stdin -pubout |
-    grep -v " PUBLIC KEY" |
-    base64 -d | tail --bytes=32 | base32 | tr -d =
-  '';
-in
-stdenv.mkDerivation rec {
-  pname = "tor";
-  version = "0.4.8.17";
-
-  src = fetchurl {
-    url = "https://dist.torproject.org/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ebRyXh1LiHueaP0JsNIkN3fVzjzUceU4WDvPb52M21Y=";
-  };
-
-  outputs = [
-    "out"
-    "geoip"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs =
-    [
-      libevent
-      openssl
-      zlib
-      xz
-      zstd
-      scrypt
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libseccomp
-      systemd
-      libcap
-    ];
-
-  patches = [ ./disable-monotonic-timer-tests.patch ];
-
-  configureFlags =
-    # allow inclusion of GPL-licensed code (needed for Proof of Work defense for onion services)
-    # for more details see
-    # https://gitlab.torproject.org/tpo/onion-services/onion-support/-/wikis/Documentation/PoW-FAQ#compiling-c-tor-with-the-pow-defense
-    [ "--enable-gpl" ]
-    ++
-      # cross compiles correctly but needs the following
-      lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "--disable-tool-name-check" ]
-    ++
-      # sandbox is broken on aarch64-linux https://gitlab.torproject.org/tpo/core/tor/-/issues/40599
-      lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-        "--disable-seccomp"
-      ];
-
-  NIX_CFLAGS_LINK = lib.optionalString stdenv.cc.isGNU "-lgcc_s";
-
-  postPatch = ''
-    substituteInPlace contrib/client-tools/torify \
-      --replace 'pathfind torsocks' true          \
-      --replace 'exec torsocks' 'exec ${torsocks}/bin/torsocks'
-
-    patchShebangs ./scripts/maint/checkShellScripts.sh
-  '';
-
-  enableParallelBuilding = true;
-
-  # disable tests on linux aarch32
-  # https://gitlab.torproject.org/tpo/core/tor/-/issues/40912
-  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32);
-
-  postInstall = ''
-    mkdir -p $geoip/share/tor
-    mv $out/share/tor/geoip{,6} $geoip/share/tor
-    rm -rf $out/share/tor
-    ln -s ${tor-client-auth-gen} $out/bin/tor-client-auth-gen
-  '';
-
-  passthru = {
-    tests.tor = nixosTests.tor;
-    updateScript = import ./update.nix {
-      inherit lib;
-      inherit
-        writeScript
-        common-updater-scripts
-        bash
-        coreutils
-        curl
-        gnupg
-        gnugrep
-        gnused
-        nix
-        ;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://www.torproject.org/";
-    description = "Anonymizing overlay network";
-
-    longDescription = ''
-      Tor helps improve your privacy by bouncing your communications around a
-      network of relays run by volunteers all around the world: it makes it
-      harder for somebody watching your Internet connection to learn what sites
-      you visit, and makes it harder for the sites you visit to track you. Tor
-      works with many of your existing applications, including web browsers,
-      instant messaging clients, remote login, and other applications based on
-      the TCP protocol.
-    '';
-
-    license = with licenses; [
-      bsd3
-      gpl3Only
-    ];
-
-    maintainers = with maintainers; [
-      thoughtpolice
-      joachifm
-      prusnak
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/tor/disable-monotonic-timer-tests.patch b/pkgs/tools/security/tor/disable-monotonic-timer-tests.patch
deleted file mode 100644
index bb124c394f25..000000000000
--- a/pkgs/tools/security/tor/disable-monotonic-timer-tests.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/src/test/test_util.c b/src/test/test_util.c
-index 0d86a5ab5..e93c6ba89 100644
---- a/src/test/test_util.c
-+++ b/src/test/test_util.c
-@@ -6490,13 +6490,9 @@ test_util_monotonic_time(void *arg)
-   /* We need to be a little careful here since we don't know the system load.
-    */
-   tt_i64_op(monotime_diff_msec(&mt1, &mt2), OP_GE, 175);
--  tt_i64_op(monotime_diff_msec(&mt1, &mt2), OP_LT, 1000);
-   tt_i64_op(monotime_coarse_diff_msec(&mtc1, &mtc2), OP_GE, 125);
--  tt_i64_op(monotime_coarse_diff_msec(&mtc1, &mtc2), OP_LT, 1000);
-   tt_u64_op(nsec2-nsec1, OP_GE, 175000000);
--  tt_u64_op(nsec2-nsec1, OP_LT, 1000000000);
-   tt_u64_op(nsecc2-nsecc1, OP_GE, 125000000);
--  tt_u64_op(nsecc2-nsecc1, OP_LT, 1000000000);
- 
-   tt_u64_op(msec1, OP_GE, nsec1 / 1000000);
-   tt_u64_op(usec1, OP_GE, nsec1 / 1000);
-@@ -6509,8 +6509,6 @@ test_util_monotonic_time(void *arg)
- 
-   uint64_t coarse_stamp_diff =
-     monotime_coarse_stamp_units_to_approx_msec(stamp2-stamp1);
--  tt_u64_op(coarse_stamp_diff, OP_GE, 120);
--  tt_u64_op(coarse_stamp_diff, OP_LE, 1200);
- 
-   {
-     uint64_t units = monotime_msec_to_approx_coarse_stamp_units(5000);
-@@ -6515,8 +6515,8 @@ test_util_monotonic_time(void *arg)
-   {
-     uint64_t units = monotime_msec_to_approx_coarse_stamp_units(5000);
-     uint64_t ms = monotime_coarse_stamp_units_to_approx_msec(units);
--    tt_u64_op(ms, OP_GE, 4950);
--    tt_u64_op(ms, OP_LT, 5050);
-+    tt_u64_op(ms, OP_GE, 4000);
-+    tt_u64_op(ms, OP_LT, 6000);
-   }
- 
-  done:
-@@ -6640,9 +6640,6 @@ test_util_monotonic_time_add_msec(void *arg)
-   monotime_coarse_add_msec(&ct2, &ct1, 1337);
-   tt_i64_op(monotime_diff_msec(&t1, &t2), OP_EQ, 1337);
-   tt_i64_op(monotime_coarse_diff_msec(&ct1, &ct2), OP_EQ, 1337);
--  // The 32-bit variant must be within 1% of the regular one.
--  tt_int_op(monotime_coarse_diff_msec32_(&ct1, &ct2), OP_GT, 1323);
--  tt_int_op(monotime_coarse_diff_msec32_(&ct1, &ct2), OP_LT, 1350);
- 
-   /* Add 1337 msec twice more; make sure that any second rollover issues
-    * worked. */
diff --git a/pkgs/tools/security/tor/update.nix b/pkgs/tools/security/tor/update.nix
deleted file mode 100644
index c1eaa3c1c148..000000000000
--- a/pkgs/tools/security/tor/update.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  writeScript,
-  common-updater-scripts,
-  bash,
-  coreutils,
-  curl,
-  gnugrep,
-  gnupg,
-  gnused,
-  nix,
-}:
-
-let
-  downloadPageUrl = "https://dist.torproject.org";
-
-  # See https://support.torproject.org/little-t-tor/#fetching-the-tor-developers-key
-  signingKeys = [
-    "514102454D0A87DB0767A1EBBE6A0531C18A9179" # Alexander Færøy
-    "B74417EDDF22AC9F9E90F49142E86A2A11F48D36" # David Goulet
-    "2133BC600AB133E1D826D173FE43009C4607B1FB" # Nick Mathewson
-  ];
-in
-
-writeScript "update-tor" ''
-  #! ${bash}/bin/bash
-
-  set -eu -o pipefail
-
-  export PATH=${
-    lib.makeBinPath [
-      common-updater-scripts
-      coreutils
-      curl
-      gnugrep
-      gnupg
-      gnused
-      nix
-    ]
-  }
-
-  srcBase=$(curl -L --list-only -- "${downloadPageUrl}" \
-    | grep -Eo 'tor-([[:digit:]]+\.?)+\.tar\.gz' \
-    | sort -Vu \
-    | tail -n1)
-  srcFile=$srcBase
-  srcUrl=${downloadPageUrl}/$srcBase
-
-  srcName=''${srcBase/.tar.gz/}
-  srcVers=(''${srcName//-/ })
-  version=''${srcVers[1]}
-
-  checksumUrl=$srcUrl.sha256sum
-  checksumFile=''${checksumUrl##*/}
-
-  sigUrl=$checksumUrl.asc
-  sigFile=''${sigUrl##*/}
-
-  # upstream does not support byte ranges ...
-  [[ -e "$srcFile" ]] || curl -L -o "$srcFile" -- "$srcUrl"
-  [[ -e "$checksumFile" ]] || curl -L -o "$checksumFile" -- "$checksumUrl"
-  [[ -e "$sigFile" ]] || curl -L -o "$sigFile" -- "$sigUrl"
-
-  export GNUPGHOME=$PWD/gnupg
-  mkdir -m 700 -p "$GNUPGHOME"
-
-  gpg --batch --recv-keys ${lib.concatStringsSep " " (map (x: "'${x}'") signingKeys)}
-  gpg --batch --verify "$sigFile" "$checksumFile"
-
-  sha256sum -c "$checksumFile"
-
-  update-source-version tor "$version" "$(cut -d ' ' "$checksumFile")"
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e31d8a76d5c1..cbdb29eb9332 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4488,8 +4488,6 @@ with pkgs;
     }
   );
 
-  tor = callPackage ../tools/security/tor { };
-
   trackma-curses = trackma.override { withCurses = true; };
 
   trackma-gtk = trackma.override { withGTK = true; };
