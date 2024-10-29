From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardened-chromium: init at 130.0.6723.69
Date: Tue, 29 Oct 2024 21:53:45 +0000
Message-ID: <352208.patch.769646f0499a@nixpkgs.nixlore.dev>
In-Reply-To: <352208@nixpkgs.nixlore.dev>
References: <352208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352208/commits/769646f0499ac8374cfc984430039dd3a087cc71
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/browser.nix  |  2 +-
 .../networking/browsers/chromium/common.nix   |  9 ++++++
 .../networking/browsers/chromium/default.nix  |  7 ++--
 .../networking/browsers/chromium/hardened.nix | 32 +++++++++++++++++++
 .../browsers/chromium/upstream-info.nix       | 16 ++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 6 files changed, 68 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/chromium/hardened.nix

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 5b77afaaf3eb..2a328c87fce4 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -1,6 +1,6 @@
 { lib, mkChromiumDerivation
 , channel, chromiumVersionAtLeast
-, enableWideVine, ungoogled
+, enableWideVine, ungoogled, hardened
 }:
 
 mkChromiumDerivation (base: rec {
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 9e2a0d173ffc..56943fce5ca5 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -52,6 +52,7 @@
 , proprietaryCodecs ? true
 , pulseSupport ? false, libpulseaudio ? null
 , ungoogled ? false, ungoogled-chromium
+, hardened ? false, hardened-chromium
 # Optional dependencies:
 , libgcrypt ? null # cupsSupport
 , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
@@ -117,6 +118,9 @@ let
   ungoogler = ungoogled-chromium {
     inherit (upstream-info.deps.ungoogled-patches) rev hash;
   };
+  hardener = hardened-chromium {
+    inherit (upstream-info.deps.hardened-patches) rev hash;
+  };
 
   # There currently isn't a (much) more concise way to get a stdenv
   # that uses lld as its linker without bootstrapping pkgsLLVM; see
@@ -416,6 +420,11 @@ let
     '' + lib.optionalString ungoogled ''
       ${ungoogler}/utils/patches.py . ${ungoogler}/patches
       ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
+    '' + lib.optionalString hardened ''
+      for f in ${hardener}/fedora_patches/* ${hardener}/vanadium_patches/* ${hardener}/patches/*; do
+        echo "patching!!" "$f"
+        patch -p1 --ignore-whitespace -i "$f" -d . --no-backup-if-mismatch || true
+      done
     '';
 
     llvmCcAndBintools = symlinkJoin {
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 767e244a6cd1..7c594b62ac08 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -15,6 +15,7 @@
 , proprietaryCodecs ? true
 , enableWideVine ? false
 , ungoogled ? false # Whether to build chromium or ungoogled-chromium
+, hardened ? false
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux
 , commandLineArgs ? ""
@@ -48,7 +49,7 @@ let
     mkChromiumDerivation = callPackage ./common.nix ({
       inherit channel chromiumVersionAtLeast versionRange;
       inherit proprietaryCodecs
-              cupsSupport pulseSupport ungoogled;
+              cupsSupport pulseSupport ungoogled hardened;
       gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
         inherit (upstream-info.deps.gn) version;
         src = fetchgit {
@@ -69,7 +70,7 @@ let
     });
 
     browser = callPackage ./browser.nix {
-      inherit channel chromiumVersionAtLeast enableWideVine ungoogled;
+      inherit channel chromiumVersionAtLeast enableWideVine ungoogled hardened;
     };
 
     # ungoogled-chromium is, contrary to its name, not a build of
@@ -78,6 +79,8 @@ let
     # contains python scripts which get /nix/store/.../bin/python3
     # patched into their shebangs.
     ungoogled-chromium = pkgsBuildBuild.callPackage ./ungoogled.nix {};
+    # hardened-chromium is also a collection of patches
+    hardened-chromium = pkgsBuildBuild.callPackage ./hardened.nix {};
   };
 
   suffix = lib.optionalString (channel != "stable" && channel != "ungoogled-chromium") ("-" + channel);
diff --git a/pkgs/applications/networking/browsers/chromium/hardened.nix b/pkgs/applications/networking/browsers/chromium/hardened.nix
new file mode 100644
index 000000000000..12c689e5692b
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/hardened.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+  patch,
+}:
+
+{
+  rev,
+  hash,
+}:
+
+stdenv.mkDerivation {
+  pname = "hardened-chromium";
+
+  version = rev;
+
+  src = fetchFromGitHub {
+    owner = "secureblue";
+    repo = "hardened-chromium";
+    inherit rev hash;
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    mkdir $out
+    cp -R *patches $out/
+  '';
+}
diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
index 202375b4867e..51b53ee3fdff 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.nix
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
@@ -1,4 +1,20 @@
 {
+  hardened-chromium = {
+    deps = {
+      gn = {
+        hash = "sha256-iNXRq3Mr8+wmY1SR4sV7yd2fDiIZ94eReelwFI0UhGU=";
+        rev = "20806f79c6b4ba295274e3a589d85db41a02fdaa";
+        url = "https://gn.googlesource.com/gn";
+        version = "2024-09-09";
+      };
+      hardened-patches = {
+        hash = "sha256-+IBvTK03ZxX+5p3EG/Y94hi0oCOUMzYu1EjpVDJD+8M=";
+        rev = "2d63d210fa0e95c214bc05b91cef38a9015ffb7c";
+      };
+    };
+    hash = "sha256-k0epbUw9D3Vx7ELNDXIFEnsML+cYvDnHZFOW0kz4Kq8=";
+    version = "130.0.6723.69";
+  };
   stable = {
     chromedriver = {
       hash_darwin = "sha256-SZfl93TcaD9j59zGflPFmHgIP5NaS8bgDi3l3SRRFiI=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78432a806ea6..9c0ccc1bc767 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20057,6 +20057,11 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  hardened-chromium = callPackage ../applications/networking/browsers/chromium ((config.chromium or {}) // {
+    hardened = true;
+    channel = "hardened-chromium";
+  });
+
   harfbuzz = callPackage ../development/libraries/harfbuzz {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices CoreText;
   };
