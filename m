From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.equations: 1.3.1+8.20 -> 1.3.1+9.0
Date: Fri, 31 Jan 2025 15:50:27 +0000
Message-ID: <378299.patch.80e989181bcb@nixpkgs.nixlore.dev>
In-Reply-To: <378299@nixpkgs.nixlore.dev>
References: <378299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378299/commits/80e989181bcb6eafe34312d458653a80b953029f
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/equations/default.nix            | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index ca413d532f6b..e8f49d2337b0 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -10,8 +10,13 @@
   pname = "equations";
   owner = "mattam82";
   repo = "Coq-Equations";
+  opam-name = "rocq-equations";
   inherit version;
   defaultVersion = lib.switch coq.coq-version [
+    {
+      case = "9.0";
+      out = "1.3.1+9.0";
+    }
     {
       case = "8.20";
       out = "1.3.1+8.20";
@@ -117,9 +122,14 @@
   release."1.3+8.19".sha256 = "sha256-roBCWfAHDww2Z2JbV5yMI3+EOfIsv3WvxEcUbBiZBsk=";
   release."1.3.1+8.20".rev = "v1.3.1-8.20";
   release."1.3.1+8.20".sha256 = "sha256-u8LB1KiACM5zVaoL7dSdHYvZgX7pf30VuqtjLLGuTzc=";
+  release."1.3.1+9.0".rev = "v1.3.1-9.0";
+  release."1.3.1+9.0".sha256 = "sha256-186Z0/wCuGAjIvG1LoYBMPooaC6HmnKWowYXuR0y6bA=";
 
   mlPlugin = true;
 
+  useDuneifVersion =
+    v: v != null && (v == "dev" || lib.versionAtLeast v "1.3.1+9.0");
+
   propagatedBuildInputs = [ stdlib ];
 
   meta = with lib; {
@@ -128,8 +138,12 @@
     maintainers = with maintainers; [ jwiegley ];
   };
 }).overrideAttrs
-  (o: {
+  (o: if o.version != null && o.version != "dev"
+         && !(lib.versionAtLeast o.version "1.3.1+9.0") then {
     preBuild = "coq_makefile -f _CoqProject -o Makefile${
       lib.optionalString (lib.versionAtLeast o.version "1.2.1" || o.version == "dev") ".coq"
     }";
+  } else {
+    propagatedBuildInputs = o.propagatedBuildInputs
+      ++ [ coq.ocamlPackages.ppx_optcomp ];
   })
