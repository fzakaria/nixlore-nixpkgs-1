From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] python312Packages.python-redis-lock: modernize
Date: Sat, 24 Aug 2024 00:37:22 +0000
Message-ID: <336899.patch.1fe9dc27f34d@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/1fe9dc27f34d214aeec51e9e9c7c8cb187b16429
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-redis-lock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
index bca7ec7225d3..e50bbeff87ce 100644
--- a/pkgs/development/python-modules/python-redis-lock/default.nix
+++ b/pkgs/development/python-modules/python-redis-lock/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   # Fix django tests
   postPatch = ''
     substituteInPlace tests/test_project/settings.py \
-      --replace "USE_L10N = True" ""
+      --replace-fail "USE_L10N = True" ""
   '';
 
   patches = [
