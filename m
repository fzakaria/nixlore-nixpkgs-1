From: "shobu13" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] strawberry-graphql: added typer and graphlib-backport to build input, replaced click by typer in debug-server optional-dep
Date: Tue, 22 Oct 2024 10:50:52 +0000
Message-ID: <350455.patch.cee263c4fd18@nixpkgs.nixlore.dev>
In-Reply-To: <350455@nixpkgs.nixlore.dev>
References: <350455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350455/commits/cee263c4fd18788f8cb088b1d9f6b5361a8b5e2e
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strawberry-graphql/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index d765d02504d4..2112951633d2 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   chalice,
   channels,
-  click,
   daphne,
   django,
   email-validator,
@@ -40,6 +39,8 @@
   starlette,
   typing-extensions,
   uvicorn,
+  typer,
+  graphlib-backport
 }:
 
 buildPythonPackage rec {
@@ -92,7 +93,7 @@ buildPythonPackage rec {
       libcst
     ];
     debug-server = [
-      click
+      typer
       libcst
       pygments
       python-multipart
