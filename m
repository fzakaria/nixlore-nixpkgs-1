From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] girara: 0.4.3 -> 0.4.5
Date: Sat, 14 Dec 2024 22:13:26 +0000
Message-ID: <365255.patch.ad3fc738de5f@nixpkgs.nixlore.dev>
In-Reply-To: <365255@nixpkgs.nixlore.dev>
References: <365255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365255/commits/ad3fc738de5f4b645acaa8c0a9effb2704c66305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index 56354f205f24..20c7b060a78e 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   meson,
   ninja,
   pkg-config,
@@ -19,19 +19,18 @@
 
 stdenv.mkDerivation rec {
   pname = "girara";
-  version = "0.4.3";
+  version = "0.4.5";
 
   outputs = [
     "out"
     "dev"
   ];
 
-  src = fetchFromGitLab {
-    domain = "git.pwmt.org";
+  src = fetchFromGitHub {
     owner = "pwmt";
     repo = "girara";
-    rev = version;
-    hash = "sha256-/bJXdLXksTxUFC3w7zuBZY6Zh7tJxUJVbS87ENDQbDE=";
+    tag = version;
+    hash = "sha256-XjRmGgljlkvxwcbPmA9ZFAPAjbClSQDdmQU/GFeLLxI=";
   };
 
   nativeBuildInputs = [
@@ -79,15 +78,15 @@ stdenv.mkDerivation rec {
     inherit zathura;
   };
 
-  meta = with lib; {
-    homepage = "https://git.pwmt.org/pwmt/girara";
+  meta = {
+    homepage = "https://pwmt.org/projects/girara";
     description = "User interface library";
     longDescription = ''
       girara is a library that implements a GTK based VIM-like user interface
       that focuses on simplicity and minimalism.
     '';
-    license = licenses.zlib;
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.zlib;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ ];
   };
 }
