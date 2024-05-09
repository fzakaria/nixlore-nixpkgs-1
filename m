From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.9.2 -> 4.9.3
Date: Thu, 09 May 2024 17:12:01 +0000
Message-ID: <310384.patch.4077327cf7c6@nixpkgs.nixlore.dev>
In-Reply-To: <310384@nixpkgs.nixlore.dev>
References: <310384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310384/commits/4077327cf7c629423c8cfae2861873db6cb0e7d3
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickemu/package.nix  | 101 ++++++++++++++++++++++++++
 pkgs/development/quickemu/default.nix |  98 -------------------------
 pkgs/top-level/all-packages.nix       |   2 -
 3 files changed, 101 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/qu/quickemu/package.nix
 delete mode 100644 pkgs/development/quickemu/default.nix

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
new file mode 100644
index 000000000000..b5c7d07075e3
--- /dev/null
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -0,0 +1,101 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, makeWrapper
+, qemu
+, gnugrep
+, gnused
+, lsb-release
+, jq
+, procps
+, python3
+, cdrtools
+, usbutils
+, util-linux
+, socat
+, spice-gtk
+, swtpm
+, unzip
+, wget
+, xdg-user-dirs
+, xrandr
+, zsync
+, OVMF
+, OVMFFull
+, quickemu
+, curl
+, testers
+, installShellFiles
+}:
+let
+  runtimePaths = [
+    cdrtools
+    curl
+    gnugrep
+    gnused
+    jq
+    lsb-release
+    procps
+    python3
+    qemu
+    socat
+    swtpm
+    unzip
+    usbutils
+    util-linux
+    wget
+    xdg-user-dirs
+    xrandr
+    zsync
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs : {
+  pname = "quickemu";
+  version = "4.9.3";
+
+  src = fetchFromGitHub {
+    owner = "quickemu-project";
+    repo = "quickemu";
+    rev = finalAttrs.version;
+    hash = "sha256-/rByXtk107hq18VVPWf/4nX+hdYHsVrNVrTuC8yoCmw=";
+  };
+
+  postPatch = ''
+    sed -i \
+      -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${OVMFFull.firmware}","${OVMFFull.variables}" |' \
+      -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
+      -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
+      -e 's/Icon=.*qemu.svg/Icon=qemu/' \
+      quickemu
+  '';
+
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installManPage docs/quickget.1 docs/quickemu.1 docs/quickemu_conf.1
+    install -Dm755 -t "$out/bin" chunkcheck quickemu quickget windowskey
+
+    # spice-gtk needs to be put in suffix so that when virtualisation.spiceUSBRedirection
+    # is enabled, the wrapped spice-client-glib-usb-acl-helper is used
+    for f in chunkcheck quickget quickemu windowskey; do
+      wrapProgram $out/bin/$f \
+        --prefix PATH : "${lib.makeBinPath runtimePaths}" \
+        --suffix PATH : "${lib.makeBinPath [ spice-gtk ]}"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.tests = testers.testVersion { package = quickemu; };
+
+  meta = {
+    description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
+    homepage = "https://github.com/quickemu-project/quickemu";
+    mainProgram = "quickemu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fedx-sudo ];
+  };
+})
diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
deleted file mode 100644
index c8893a4e06b2..000000000000
--- a/pkgs/development/quickemu/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ lib
-, fetchFromGitHub
-, stdenv
-, makeWrapper
-, qemu
-, gnugrep
-, gnused
-, lsb-release
-, jq
-, procps
-, python3
-, cdrtools
-, usbutils
-, util-linux
-, socat
-, spice-gtk
-, swtpm
-, unzip
-, wget
-, xdg-user-dirs
-, xrandr
-, zsync
-, OVMF
-, OVMFFull
-, quickemu
-, testers
-, installShellFiles
-}:
-let
-  runtimePaths = [
-    qemu
-    gnugrep
-    gnused
-    jq
-    lsb-release
-    procps
-    python3
-    cdrtools
-    usbutils
-    util-linux
-    unzip
-    socat
-    swtpm
-    wget
-    xdg-user-dirs
-    xrandr
-    zsync
-  ];
-in
-
-stdenv.mkDerivation rec {
-  pname = "quickemu";
-  version = "4.9.2";
-
-  src = fetchFromGitHub {
-    owner = "quickemu-project";
-    repo = "quickemu";
-    rev = version;
-    hash = "sha256-StYgnFBnEJUkJDyFluMm01xhgejXc99AEldGGxIvZU0=";
-  };
-
-  postPatch = ''
-    sed -i \
-      -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${OVMFFull.firmware}","${OVMFFull.variables}" |' \
-      -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
-      -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
-      -e 's/Icon=.*qemu.svg/Icon=qemu/' \
-      quickemu
-  '';
-
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
-
-  installPhase = ''
-    runHook preInstall
-
-    installManPage docs/quickget.1 docs/quickemu.1 docs/quickemu_conf.1
-    install -Dm755 -t "$out/bin" macrecovery quickemu quickget windowskey
-
-    # spice-gtk needs to be put in suffix so that when virtualisation.spiceUSBRedirection
-    # is enabled, the wrapped spice-client-glib-usb-acl-helper is used
-    for f in macrecovery quickget quickemu windowskey; do
-      wrapProgram $out/bin/$f \
-        --prefix PATH : "${lib.makeBinPath runtimePaths}" \
-        --suffix PATH : "${lib.makeBinPath [ spice-gtk ]}"
-    done
-
-    runHook postInstall
-  '';
-
-  passthru.tests = testers.testVersion { package = quickemu; };
-
-  meta = with lib; {
-    description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
-    homepage = "https://github.com/quickemu-project/quickemu";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fedx-sudo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdbd40af2b98..899c881972af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -231,8 +231,6 @@ with pkgs;
   # Post 24.11 branch-off, this should throw an error in aliases.nix.
   addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };
 
-  quickemu = callPackage ../development/quickemu { };
-
   quickgui = callPackage ../applications/virtualization/quickgui { };
 
   adcli = callPackage ../os-specific/linux/adcli { };
