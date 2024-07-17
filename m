From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.elisp-ffi: clean
Date: Wed, 17 Jul 2024 14:57:52 +0000
Message-ID: <327942.patch.359166a810aa@nixpkgs.nixlore.dev>
In-Reply-To: <327942@nixpkgs.nixlore.dev>
References: <327942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327942/commits/359166a810aa5b103730c0e52e1bf655c745374e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/elisp-ffi/default.nix     | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
index 74b829701b0b..5a562acf25a3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
@@ -3,22 +3,17 @@
 , fetchFromGitHub
 , pkg-config
 , libffi
-, writeText
 }:
 
-let
-  rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
-in melpaBuild {
+melpaBuild {
   pname = "elisp-ffi";
-  version = "20170518.0";
-
-  commit = rev;
+  version = "1.0.0-unstable-2017-05-18";
 
   src = fetchFromGitHub {
     owner = "skeeto";
     repo = "elisp-ffi";
-    inherit rev;
-    sha256 = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
+    rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
+    hash = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -30,10 +25,6 @@ in melpaBuild {
     make
  '';
 
-  recipe = writeText "recipe" ''
-   (elisp-ffi :repo "skeeto/elisp-ffi" :fetcher github)
-  '';
-
   meta = {
     description = "Emacs Lisp Foreign Function Interface";
     longDescription = ''
@@ -42,6 +33,6 @@ in melpaBuild {
         driving a subprocess to do the heavy lifting, passing result
         values on to Emacs.
       '';
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.unlicense;
   };
 }
