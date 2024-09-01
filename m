From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] twitch-dl: 2.8.2 -> 2.9.1
Date: Sun, 01 Sep 2024 14:18:52 +0000
Message-ID: <338817.patch.1afe96285493@nixpkgs.nixlore.dev>
In-Reply-To: <338817@nixpkgs.nixlore.dev>
References: <338817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338817/commits/1afe96285493d23db68ce6d8926f9c0ea152c0b3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihabunek/twitch-dl/compare/refs/tags/2.8.2...2.9.1

Changelog: https://github.com/ihabunek/twitch-dl/blob/refs/tags/2.9.1/CHANGELOG.md
---
 pkgs/by-name/tw/twitch-dl/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index 7da567ffd4ac..881f13254c5b 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "twitch-dl";
-  version = "2.8.2";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "twitch-dl";
     rev = "refs/tags/${version}";
-    hash = "sha256-9isWxY87ppFPIA6hjyuuCqKxt7Io4h8PUhIs+SPSBvA=";
+    hash = "sha256-YsSpa3beRny+Tpn7B93OtYqYxjtAMaBa5k4I2zvKgbY=";
   };
 
   pythonRelaxDeps = [
@@ -63,6 +63,10 @@ python3Packages.buildPythonApplication rec {
     installManPage twitch-dl.1
   '';
 
+  preInstallCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
   meta = with lib; {
     description = "CLI tool for downloading videos from Twitch";
     homepage = "https://github.com/ihabunek/twitch-dl";
