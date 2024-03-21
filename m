From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pyp: update expression according to new guidelines
Date: Thu, 21 Mar 2024 01:35:04 +0000
Message-ID: <297597.patch.2caf614765bb@nixpkgs.nixlore.dev>
In-Reply-To: <297597@nixpkgs.nixlore.dev>
References: <297597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297597/commits/2caf614765bb653fc2b3b18dea1343665b43cc89
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6599f77f65c65cfb4dac3dd8eec52f21bd4e6ce)
---
 pkgs/development/python-modules/pyp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
index 48b49ae6ddcc..45ad9832aac0 100644
--- a/pkgs/development/python-modules/pyp/default.nix
+++ b/pkgs/development/python-modules/pyp/default.nix
@@ -23,9 +23,9 @@ let
 
     pyproject = true;
 
-    disabled = pythonOlder "3.6";
+    disabled = pythonOlder "3.8";
 
-    nativeBuildInputs = [
+    build-system = [
       flit-core
     ];
 
@@ -35,7 +35,7 @@ let
       jq
     ];
 
-    propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [
+    dependencies = lib.optionals (pythonOlder "3.9") [
       astunparse
     ];
 
