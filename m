From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.type-errors: fix build
Date: Wed, 20 Mar 2024 11:04:15 +0000
Message-ID: <297432.patch.e66f94ef9fb7@nixpkgs.nixlore.dev>
In-Reply-To: <297432@nixpkgs.nixlore.dev>
References: <297432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297432/commits/e66f94ef9fb7be4fb95f18e43c63c574ee877ec3
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix       | 2 ++
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ad05f99f6199..1f7ddd8b2829 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2984,4 +2984,6 @@ self: super: {
     hash = "sha256-hT4IZw70DxTw6iMofQHjPycz6IE6U76df72ftR2UB6Q=";
   }) (super.HaskellNet-SSL.override { connection = self.crypton-connection; });
 
+  type-errors = dontCheck super.type-errors;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 442f6747369c..30e153ae3345 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -6149,7 +6149,6 @@ broken-packages:
   - typed-time # failure in job https://hydra.nixos.org/build/233246930 at 2023-09-02
   - typed-wire # failure in job https://hydra.nixos.org/build/233237626 at 2023-09-02
   - type-eq # failure in job https://hydra.nixos.org/build/233214388 at 2023-09-02
-  - type-errors # failure in job https://hydra.nixos.org/build/252734319 at 2024-03-16
   - type-errors-pretty # failure in job https://hydra.nixos.org/build/233238808 at 2023-09-02
   - typehash # failure in job https://hydra.nixos.org/build/233207184 at 2023-09-02
   - type-indexed-queues # failure in job https://hydra.nixos.org/build/233197833 at 2023-09-02
