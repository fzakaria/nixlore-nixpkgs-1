From: "brprice" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papertrail: testVersion
Date: Mon, 16 Sep 2024 12:30:50 +0000
Message-ID: <342289.patch.54a555af496c@nixpkgs.nixlore.dev>
In-Reply-To: <342289@nixpkgs.nixlore.dev>
References: <342289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342289/commits/54a555af496c1fbbab02a459be753ce8cfc436af
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/papertrail/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/papertrail/default.nix b/pkgs/tools/text/papertrail/default.nix
index 5e2b080f9852..a01bc3fb889c 100644
--- a/pkgs/tools/text/papertrail/default.nix
+++ b/pkgs/tools/text/papertrail/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, bundlerEnv, ruby, bundlerUpdateScript }:
+{ lib, stdenv, bundlerEnv, ruby, bundlerUpdateScript, testers, papertrail }:
 
 let
   papertrail-env = bundlerEnv {
@@ -21,6 +21,8 @@ in stdenv.mkDerivation {
 
   passthru.updateScript = bundlerUpdateScript "papertrail";
 
+  passthru.tests.version = testers.testVersion { package = papertrail; };
+
   meta = with lib; {
     description = "Command-line client for Papertrail log management service";
     mainProgram = "papertrail";
