From: "kenshin" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gramps: replace bsddb3 with berkeleydb
Date: Sun, 12 May 2024 23:14:17 +0000
Message-ID: <311198.patch.92fd43bd759a@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198/commits/92fd43bd759a6f5a504bf5e90e6fd5e9dbde25ed
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare for Python 3.12 compatibility as bsddb3 is not officially
compatible with Python 3.10+ and Python 3.12 breaks bsddb3 tests due to
distutils being deprecated
---
 pkgs/applications/misc/gramps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 7feab95b003a..5ecab79226c8 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -69,7 +69,7 @@ buildPythonApplication rec {
   ;
 
   propagatedBuildInputs = with pythonPackages; [
-    bsddb3
+    berkeleydb
     pyicu
     pygobject3
     pycairo
