From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] haskellPackages.gogol{,-core}: unbreak
Date: Fri, 27 Dec 2024 16:27:08 +0000
Message-ID: <368578.patch.132ad67fb7be@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578/commits/132ad67fb7be7d20a4d3b8bc7bd64b415b13b98a
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 38 +++++++++++++------
 .../transitive-broken.yaml                    |  1 -
 .../haskell-modules/hackage-packages.nix      |  1 -
 3 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2327ed825f28..ba5c98e84d51 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2299,17 +2299,6 @@ self: super: {
   # 2021-08-18: streamly-posix was released with hspec 2.8.2, but it works with older versions too.
   streamly-posix = doJailbreak super.streamly-posix;
 
-  # 2024-12-27: use latest source files from github, as the hackage release is outdated
-  gogol-core = overrideCabal (drv: {
-    src = pkgs.fetchFromGitHub {
-      owner = "brendanhay";
-      repo = "gogol";
-      rev = "a9d50bbd73d2cb9675bd9bff0f50fcd108f95608";
-      sha256 = "sha256-8ilQe/Z5MLFIDY8T68azFpYW5KkSyhy3c6pgWtsje9w=";
-    };
-    postUnpack = "sourceRoot=$sourceRoot/lib/gogol-core";
-  }) super.gogol-core;
-
   # Stackage LTS 19 still has 10.*
   hadolint = super.hadolint.override {
     language-docker = self.language-docker_11_0_0;
@@ -3095,3 +3084,30 @@ self: super: {
     # 2025-01-23: jailbreak to allow base >= 4.17
     warp-systemd = doJailbreak super.warp-systemd;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
+
+# Gogol Packages
+# 2024-12-27: use latest source files from github, as the hackage release is outdated
+// (
+let
+  gogolSrc = pkgs.fetchFromGitHub {
+    owner = "brendanhay";
+    repo = "gogol";
+    rev = "a9d50bbd73d2cb9675bd9bff0f50fcd108f95608";
+    sha256 = "sha256-8ilQe/Z5MLFIDY8T68azFpYW5KkSyhy3c6pgWtsje9w=";
+  };
+  setGogolSourceRoot =
+    dir: drv:
+    (overrideCabal (drv: { src = gogolSrc; }) drv).overrideAttrs (_oldAttrs: {
+      sourceRoot = "${gogolSrc.name}/${dir}";
+    });
+in
+{
+  gogol-core = lib.pipe
+    super.gogol-core
+    [
+      (setGogolSourceRoot "lib/gogol-core")
+      (addBuildDepend self.base64_1_0)
+      (overrideCabal (drv: { editedCabalFile = null; revision = null; }))
+    ];
+  gogol = setGogolSourceRoot "lib/gogol" super.gogol;
+})
\ No newline at end of file
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 88c569ad62d2..3da9f359cb36 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1536,7 +1536,6 @@ dont-distribute-packages:
  - goal-simulation
  - goat
  - goatee-gtk
- - gogol
  - gogol-abusiveexperiencereport
  - gogol-acceleratedmobilepageurl
  - gogol-accessapproval
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 90c8a59915bc..f84b6905305a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -127332,7 +127332,6 @@ self: {
        ];
        description = "Comprehensive Google Services SDK";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "gogol-abusiveexperiencereport" = callPackage
