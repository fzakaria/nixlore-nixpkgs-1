From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.latest.nil: init
Date: Sat, 17 May 2025 09:48:51 +0000
Message-ID: <407870.patch.b7f0ea1d0ee7@nixpkgs.nixlore.dev>
In-Reply-To: <407870@nixpkgs.nixlore.dev>
References: <407870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407870/commits/b7f0ea1d0ee7cbf59b7158d1d743f6fa34c7c54b
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 32e44cd9e39c..61bacf78be73 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -18,6 +18,7 @@
   clangStdenv,
   nixpkgs-review,
   nixpkgs-reviewFull,
+  nil,
   nix-direnv,
   nix-fast-build,
   haskell,
@@ -111,6 +112,10 @@ let
             nixpkgs-review = self.nixpkgs-review;
           };
 
+          nil = nil.override {
+            nix = self.lix;
+          };
+
           nix-direnv = nix-direnv.override {
             nix = self.lix;
           };
