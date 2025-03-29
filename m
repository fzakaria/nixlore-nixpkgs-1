From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixosTests.nginx-etag: migrate to runTest
Date: Sat, 29 Mar 2025 22:56:25 +0000
Message-ID: <394455.patch.a186de0fa1ce@nixpkgs.nixlore.dev>
In-Reply-To: <394455@nixpkgs.nixlore.dev>
References: <394455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394455/commits/a186de0fa1ce0d45cf92d588653e801bcce0cd04
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix  | 2 +-
 nixos/tests/nginx-etag.nix | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1105cca178e..c7b7954ddc82 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -799,7 +799,7 @@ in {
   nghttpx = handleTest ./nghttpx.nix {};
   nginx = runTest ./nginx.nix;
   nginx-auth = runTest ./nginx-auth.nix;
-  nginx-etag = handleTest ./nginx-etag.nix {};
+  nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = handleTest ./nginx-etag-compression.nix {};
   nginx-globalredirect = handleTest ./nginx-globalredirect.nix {};
   nginx-http3 = handleTest ./nginx-http3.nix {};
diff --git a/nixos/tests/nginx-etag.nix b/nixos/tests/nginx-etag.nix
index e1154466d796..88aaefd0e476 100644
--- a/nixos/tests/nginx-etag.nix
+++ b/nixos/tests/nginx-etag.nix
@@ -1,4 +1,5 @@
-import ./make-test-python.nix {
+{ ... }:
+{
   name = "nginx-etag";
 
   nodes = {
@@ -85,7 +86,7 @@ import ./make-test-python.nix {
   testScript =
     { nodes, ... }:
     let
-      inherit (nodes.server.config.system.build) toplevel;
+      inherit (nodes.server.system.build) toplevel;
       newSystem = "${toplevel}/specialisation/pass-checks";
     in
     ''
