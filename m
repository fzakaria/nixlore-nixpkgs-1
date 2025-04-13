From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-dns: Migrate to by-name
Date: Sun, 13 Apr 2025 13:48:13 +0000
Message-ID: <398369.patch.f899cbc97ffc@nixpkgs.nixlore.dev>
In-Reply-To: <398369@nixpkgs.nixlore.dev>
References: <398369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398369/commits/f899cbc97ffcea592fe445c2febf3e797ea5a476
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-dns/package.nix  | 48 +++++++++++++++++++++++++++
 pkgs/servers/dns/acme-dns/default.nix | 48 ---------------------------
 pkgs/top-level/all-packages.nix       | 22 +++++++-----
 3 files changed, 61 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ac/acme-dns/package.nix
 delete mode 100644 pkgs/servers/dns/acme-dns/default.nix

diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
new file mode 100644
index 000000000000..bb840e282707
--- /dev/null
+++ b/pkgs/by-name/ac/acme-dns/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "acme-dns";
+  # Unstable version to allow building with toolchains later than EOL Go 1.22,
+  # see https://github.com/joohoi/acme-dns/issues/365
+  version = "1.1-unstable-2024-12-15";
+
+  src = fetchFromGitHub {
+    owner = "joohoi";
+    repo = "acme-dns";
+    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
+    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
+  };
+
+  # Fetching of goModules fails with 'go: updates to go.mod needed'
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail 'go 1.22' 'go 1.22.0' \
+      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
+  '';
+
+  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
+
+  postInstall = ''
+    install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
+    substituteInPlace $out/lib/systemd/system/acme-dns.service --replace "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
+  '';
+
+  passthru.tests = { inherit (nixosTests) acme-dns; };
+
+  meta = {
+    description = "Limited DNS server to handle ACME DNS challenges easily and securely";
+    homepage = "https://github.com/joohoi/acme-dns";
+    changelog = "https://github.com/joohoi/acme-dns/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emilylange ];
+    mainProgram = "acme-dns";
+    # Tests time out on darwin.
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/servers/dns/acme-dns/default.nix b/pkgs/servers/dns/acme-dns/default.nix
deleted file mode 100644
index bb840e282707..000000000000
--- a/pkgs/servers/dns/acme-dns/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  stdenv,
-}:
-
-buildGoModule rec {
-  pname = "acme-dns";
-  # Unstable version to allow building with toolchains later than EOL Go 1.22,
-  # see https://github.com/joohoi/acme-dns/issues/365
-  version = "1.1-unstable-2024-12-15";
-
-  src = fetchFromGitHub {
-    owner = "joohoi";
-    repo = "acme-dns";
-    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
-    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
-  };
-
-  # Fetching of goModules fails with 'go: updates to go.mod needed'
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail 'go 1.22' 'go 1.22.0' \
-      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
-  '';
-
-  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
-
-  postInstall = ''
-    install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
-    substituteInPlace $out/lib/systemd/system/acme-dns.service --replace "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
-  '';
-
-  passthru.tests = { inherit (nixosTests) acme-dns; };
-
-  meta = {
-    description = "Limited DNS server to handle ACME DNS challenges easily and securely";
-    homepage = "https://github.com/joohoi/acme-dns";
-    changelog = "https://github.com/joohoi/acme-dns/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emilylange ];
-    mainProgram = "acme-dns";
-    # Tests time out on darwin.
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69583de3f219..44831d41f71d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -949,10 +949,6 @@ with pkgs;
 
   makeHardcodeGsettingsPatch = callPackage ../build-support/make-hardcode-gsettings-patch { };
 
-  mitm-cache = callPackage ../build-support/mitm-cache {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   # intended to be used like nix-build -E 'with import <nixpkgs> { }; enableDebugging fooPackage'
   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
 
@@ -1027,8 +1023,6 @@ with pkgs;
   _7zz = darwin.apple_sdk_11_0.callPackage ../tools/archivers/7zz { };
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acme-dns = callPackage ../servers/dns/acme-dns/default.nix { };
-
   acquire = with python3Packages; toPythonApplication acquire;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
@@ -2541,7 +2535,9 @@ with pkgs;
 
   klipper = callPackage ../servers/klipper { };
 
-  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
+  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix {
+    gcc-arm-embedded = gcc-arm-embedded-13;
+  };
 
   klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { };
 
@@ -6369,7 +6365,7 @@ with pkgs;
     inherit (llvmPackages_15) llvm;
   };
 
-  gcc-arm-embedded = gcc-arm-embedded-14;
+  gcc-arm-embedded = gcc-arm-embedded-12;
 
   # It would be better to match the default gcc so that there are no linking errors
   # when using C/C++ libraries in D packages, but right now versions >= 12 are broken.
@@ -7589,6 +7585,12 @@ with pkgs;
     bluezSupport = lib.meta.availableOn stdenv.hostPlatform bluez;
     x11Support = true;
   };
+  python39Full = python39.override {
+    self = python39Full;
+    pythonAttr = "python39Full";
+    bluezSupport = lib.meta.availableOn stdenv.hostPlatform bluez;
+    x11Support = true;
+  };
   python310Full = python310.override {
     self = python310Full;
     pythonAttr = "python310Full";
@@ -7633,6 +7635,7 @@ with pkgs;
   pythonInterpreters = callPackage ./../development/interpreters/python { };
   inherit (pythonInterpreters)
     python27
+    python39
     python310
     python311
     python312
@@ -7648,6 +7651,7 @@ with pkgs;
 
   # Python package sets.
   python27Packages = python27.pkgs;
+  python39Packages = python39.pkgs;
   python310Packages = python310.pkgs;
   python311Packages = python311.pkgs;
   python312Packages = recurseIntoAttrs python312.pkgs;
@@ -17684,7 +17688,7 @@ with pkgs;
 
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
-  stuntrally = callPackage ../games/stuntrally { boost = boost183; };
+  stuntrally = callPackage ../games/stuntrally { };
 
   superTuxKart = darwin.apple_sdk_11_0.callPackage ../games/super-tux-kart {
     inherit (darwin.apple_sdk_11_0.frameworks)
