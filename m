From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] etebase: use dependencies from overriden python...
Date: Tue, 05 Mar 2024 16:50:17 +0000
Message-ID: <293538.patch.59d7c63c14ea@nixpkgs.nixlore.dev>
In-Reply-To: <293538@nixpkgs.nixlore.dev>
References: <293538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293538/commits/59d7c63c14ea9351c50be8ae25f6481fe2434560
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interpreter, as per review comment.
---
 pkgs/servers/etebase/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index 594f2b16c9e7..6d4e41d25321 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -1,17 +1,8 @@
 { lib
 , fetchFromGitHub
-, aiofiles
-, django_3
-, fastapi
-, msgpack
-, pynacl
-, redis
-, typing-extensions
 , withLdap ? true
 , python3
-, python-ldap
 , withPostgres ? true
-, psycopg2
 , nix-update-script
 , nixosTests
 }:
@@ -38,12 +29,20 @@ python.pkgs.buildPythonPackage rec {
   patches = [ ./secret.patch ];
 
   propagatedBuildInputs = [
+  propagatedBuildInputs = with python.pkgs; [
     aiofiles
     django_3
     fastapi
     msgpack
     pynacl
     redis
+    uvicorn
+    websockets
+    watchfiles
+    uvloop
+    pyyaml
+    python-dotenv
+    httptools
     typing-extensions
   ] ++ lib.optional withLdap python-ldap
     ++ lib.optional withPostgres psycopg2;
