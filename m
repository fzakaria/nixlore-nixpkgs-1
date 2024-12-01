From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: fix fhsenv version
Date: Sun, 01 Dec 2024 22:12:40 +0000
Message-ID: <360889.patch.afb7a68ef79c@nixpkgs.nixlore.dev>
In-Reply-To: <360889@nixpkgs.nixlore.dev>
References: <360889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360889/commits/afb7a68ef79c1ba0fa57f2197ac23e0d174566ab
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 57317416651a..e5b886cd3805 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -64,7 +64,8 @@ let
         '');
 in
   buildFHSEnv {
-    name = "conda-shell";
+    pname = "conda-shell";
+    inherit version;
     targetPkgs = pkgs: (builtins.concatLists [ [ conda ] condaDeps extraPkgs]);
     profile = ''
       # Add conda to PATH
