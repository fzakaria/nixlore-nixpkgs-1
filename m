From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.nginx-tmpdir: migrate to runTest
Date: Sun, 30 Mar 2025 12:13:49 +0000
Message-ID: <394588.patch.4ec639a1d9c5@nixpkgs.nixlore.dev>
In-Reply-To: <394588@nixpkgs.nixlore.dev>
References: <394588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394588/commits/4ec639a1d9c501ce7febf1d15088500c85f9b367
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix    | 2 +-
 nixos/tests/nginx-tmpdir.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d03bda5cd2c9..26b98ff8b2d7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -812,7 +812,7 @@ in {
   nginx-redirectcode = runTest ./nginx-redirectcode.nix;
   nginx-sso = runTest ./nginx-sso.nix;
   nginx-status-page = runTest ./nginx-status-page.nix;
-  nginx-tmpdir = handleTest ./nginx-tmpdir.nix {};
+  nginx-tmpdir = runTest ./nginx-tmpdir.nix;
   nginx-unix-socket = handleTest ./nginx-unix-socket.nix {};
   nginx-variants = handleTest ./nginx-variants.nix {};
   nifi = handleTestOn ["x86_64-linux"] ./web-apps/nifi.nix {};
diff --git a/nixos/tests/nginx-tmpdir.nix b/nixos/tests/nginx-tmpdir.nix
index 80e999222155..d9dd2adefdfb 100644
--- a/nixos/tests/nginx-tmpdir.nix
+++ b/nixos/tests/nginx-tmpdir.nix
@@ -1,7 +1,8 @@
 let
   dst-dir = "/run/nginx-test-tmpdir-uploads";
 in
-import ./make-test-python.nix {
+{ ... }:
+{
   name = "nginx-tmpdir";
 
   nodes.machine =
