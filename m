From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.logutils: patch path to redis-server
Date: Thu, 02 May 2024 22:31:46 +0000
Message-ID: <308634.patch.faa6495d78a2@nixpkgs.nixlore.dev>
In-Reply-To: <308634@nixpkgs.nixlore.dev>
References: <308634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308634/commits/faa6495d78a2c1c64ee71a64f8fe1b1a494c7779
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/logutils/default.nix b/pkgs/development/python-modules/logutils/default.nix
index ffcdc494b41e..b46ff4b13442 100644
--- a/pkgs/development/python-modules/logutils/default.nix
+++ b/pkgs/development/python-modules/logutils/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace tests/test_dictconfig.py \
       --replace-fail "assertEquals" "assertEqual"
+    substituteInPlace tests/test_redis.py \
+      --replace-fail "'redis-server'" "'${redis-server}/bin/redis-server'"
   '';
 
   build-system = [
@@ -33,7 +35,6 @@ buildPythonPackage rec {
   dependencies = [
     pytestCheckHook
     redis
-    redis-server
   ];
 
   disabledTests = [
