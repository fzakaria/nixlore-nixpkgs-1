From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] haskellPackages.gogol-core: unbreak
Date: Fri, 27 Dec 2024 16:27:07 +0000
Message-ID: <368578.patch.6de4685e778d@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578/commits/6de4685e778d3ef349b49e7893e0014133a62c1e
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 14 +++++++---
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 --
 .../patches/gogol-core-144.patch              | 26 -------------------
 4 files changed, 10 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/gogol-core-144.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f7c3a7524667..2327ed825f28 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2299,10 +2299,16 @@ self: super: {
   # 2021-08-18: streamly-posix was released with hspec 2.8.2, but it works with older versions too.
   streamly-posix = doJailbreak super.streamly-posix;
 
-  # Fix from https://github.com/brendanhay/gogol/pull/144 which has seen no release
-  # Can't use fetchpatch as it required tweaking the line endings as the .cabal
-  # file revision on hackage was gifted CRLF line endings
-  gogol-core = appendPatch ./patches/gogol-core-144.patch super.gogol-core;
+  # 2024-12-27: use latest source files from github, as the hackage release is outdated
+  gogol-core = overrideCabal (drv: {
+    src = pkgs.fetchFromGitHub {
+      owner = "brendanhay";
+      repo = "gogol";
+      rev = "a9d50bbd73d2cb9675bd9bff0f50fcd108f95608";
+      sha256 = "sha256-8ilQe/Z5MLFIDY8T68azFpYW5KkSyhy3c6pgWtsje9w=";
+    };
+    postUnpack = "sourceRoot=$sourceRoot/lib/gogol-core";
+  }) super.gogol-core;
 
   # Stackage LTS 19 still has 10.*
   hadolint = super.hadolint.override {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ce0d14775cdf..a0b76c871ed5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2121,7 +2121,6 @@ broken-packages:
   - godot-megaparsec # failure in job https://hydra.nixos.org/build/233252882 at 2023-09-02
   - gofer-prelude # failure in job https://hydra.nixos.org/build/233237015 at 2023-09-02
   - goggles-gcs # failure in job https://hydra.nixos.org/build/252711128 at 2024-03-16
-  - gogol-core # failure in job https://hydra.nixos.org/build/233245807 at 2023-09-02
   - gooey # failure in job https://hydra.nixos.org/build/233192207 at 2023-09-02
   - google-cloud # failure in job https://hydra.nixos.org/build/233218503 at 2023-09-02
   - GoogleCodeJam # failure in job https://hydra.nixos.org/build/233234738 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 94043f0a2874..90c8a59915bc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -128101,8 +128101,6 @@ self: {
        testHaskellDepends = [ base tasty ];
        description = "Core data types and functionality for Gogol libraries";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "gogol-customsearch" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/gogol-core-144.patch b/pkgs/development/haskell-modules/patches/gogol-core-144.patch
deleted file mode 100644
index 4e1ae86c0029..000000000000
--- a/pkgs/development/haskell-modules/patches/gogol-core-144.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/gogol-core.cabal b/gogol-core.cabal
-index 4c47988..caa4796 100644
---- a/gogol-core.cabal
-+++ b/gogol-core.cabal
-@@ -62,7 +62,7 @@ library
-         , lens                 >= 4.4
-         , resourcet            >= 1.1
-         , scientific           >= 0.3
--        , servant              >= 0.4.4
-+        , servant              >= 0.14.1
-         , text                 >= 1.1
-         , unordered-containers >= 0.2.5
- 
-diff --git a/src/Network/Google/Prelude.hs b/src/Network/Google/Prelude.hs
-index a4ad9de..795c690 100644
---- a/src/Network/Google/Prelude.hs
-+++ b/src/Network/Google/Prelude.hs
-@@ -28,7 +28,7 @@ import Network.HTTP.Client as Export (RequestBody)
- import Numeric.Natural     as Export (Natural)
- import Prelude             as Export hiding (product, span, any, Word)
- import Servant.API         as Export hiding (Headers, Link, getResponse, Stream, ResponseHeader, Header, header)
--import Servant.Utils.Links as Export hiding (Link)
-+import Servant.Links       as Export hiding (Link)
- import Web.HttpApiData     as Export (FromHttpApiData (..), ToHttpApiData (..))
- 
- import Network.Google.Data.Bytes   as Export
