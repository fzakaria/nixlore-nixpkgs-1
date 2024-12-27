From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskellPackages.gogol{-core}: add version assert
Date: Fri, 27 Dec 2024 16:27:11 +0000
Message-ID: <368578.patch.e5064c2d11d9@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578/commits/e5064c2d11d971f2e62c6f3052f29a34997002be
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 67f0e091e9f1..5bfb3c16d44d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3107,12 +3107,12 @@ let
   ) {}) gogolServices;
 in
 {
-  gogol-core = lib.pipe
+  gogol-core = assert super.gogol-core.version == "0.5.0"; lib.pipe
     super.gogol-core
     [
       (setGogolSourceRoot "lib/gogol-core")
       (addBuildDepend self.base64_1_0)
       (overrideCabal (drv: { editedCabalFile = null; revision = null; }))
     ];
-  gogol = setGogolSourceRoot "lib/gogol" super.gogol;
+  gogol = assert super.gogol.version == "0.5.0"; setGogolSourceRoot "lib/gogol" super.gogol;
 } // gogolServiceOverrides)
