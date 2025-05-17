From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.latest.npins: init
Date: Sat, 17 May 2025 09:57:32 +0000
Message-ID: <407874.patch.1bbe71da074f@nixpkgs.nixlore.dev>
In-Reply-To: <407874@nixpkgs.nixlore.dev>
References: <407874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407874/commits/1bbe71da074f30fb93e021de015db8bbe6b1b648
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 494c35050823..cf0b1c777d58 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -15,6 +15,7 @@
   clangStdenv,
   nix-direnv,
   nix-fast-build,
+  npins,
   colmena,
 
   storeDir ? "/nix/store",
@@ -104,6 +105,10 @@ let
             inherit (self) nix-eval-jobs;
           };
 
+          npins = npins.override {
+            nix = self.lix;
+          };
+
           colmena = colmena.override {
             nix = self.lix;
             inherit (self) nix-eval-jobs;
