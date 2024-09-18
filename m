From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fedifetcher: check if all requirements are there
Date: Wed, 18 Sep 2024 12:33:06 +0000
Message-ID: <342789.patch.4fcd1d390881@nixpkgs.nixlore.dev>
In-Reply-To: <342789@nixpkgs.nixlore.dev>
References: <342789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342789/commits/4fcd1d39088163ad80e0682111949e22e9e17916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until we have a proper wheel, we can check with that if all deps are
there.

https://github.com/nanos/FediFetcher/issues/177
---
 pkgs/tools/misc/fedifetcher/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fedifetcher/default.nix b/pkgs/tools/misc/fedifetcher/default.nix
index a15b2c516edf..f141c713b165 100644
--- a/pkgs/tools/misc/fedifetcher/default.nix
+++ b/pkgs/tools/misc/fedifetcher/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3 }:
+{ lib, fetchFromGitHub, python3, stdenv }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fedifetcher";
@@ -26,6 +26,14 @@ python3.pkgs.buildPythonApplication rec {
     runHook postInstall
   '';
 
+  checkPhase = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    runHook preCheck
+
+    $out/bin/fedifetcher --help>/dev/null
+
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Tool for Mastodon that automatically fetches missing replies and posts from other fediverse instances";
     longDescription = ''
