From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27Packages.corner.nativeBuildInputs: fix the eval
Date: Tue, 23 Jul 2024 19:54:35 +0000
Message-ID: <329490.patch.25ecaa1c9946@nixpkgs.nixlore.dev>
In-Reply-To: <329490@nixpkgs.nixlore.dev>
References: <329490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329490/commits/25ecaa1c99465582d2e08b1ed929fa22d927c310
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. pypy27Packages.corner.nativeBuildInputs
    error:
       error: attribute 'optional-dependencies' missing
---
 pkgs/development/python-modules/corner/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
index c69bf902d556..68446453e200 100644
--- a/pkgs/development/python-modules/corner/default.nix
+++ b/pkgs/development/python-modules/corner/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   dependencies = [ matplotlib ];
 
-  optional-dependencies = {
+  passthru.optional-dependencies = {
     arviz = [ arviz ];
     docs = [
       arviz
