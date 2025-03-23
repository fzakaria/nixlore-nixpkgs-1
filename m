From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.discordpy: 2.4.0 -> 2.5.2
Date: Sun, 23 Mar 2025 13:15:42 +0000
Message-ID: <392368.patch.7c3c04344ddc@nixpkgs.nixlore.dev>
In-Reply-To: <392368@nixpkgs.nixlore.dev>
References: <392368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392368/commits/7c3c04344ddc366581e1b48824606d2d5d694ffa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Rapptz/discord.py/compare/refs/tags/v2.4.0...v2.5.2

Changelog: https://github.com/Rapptz/discord.py/blob/v2.5.2/docs/whats_new.rst
---
 .../python-modules/discordpy/default.nix           | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index 6c79141e65f6..922d2535013d 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -2,18 +2,19 @@
   lib,
   stdenv,
   aiohttp,
+  audioop-lts,
   buildPythonPackage,
   fetchFromGitHub,
+  ffmpeg,
   libopus,
   pynacl,
-  withVoice ? true,
-  ffmpeg,
   setuptools,
+  withVoice ? true,
 }:
 
 let
   pname = "discord.py";
-  version = "2.4.0";
+  version = "2.5.2";
 in
 buildPythonPackage {
   inherit pname version;
@@ -23,12 +24,15 @@ buildPythonPackage {
     owner = "Rapptz";
     repo = "discord.py";
     tag = "v${version}";
-    hash = "sha256-GIwXx7bRCH2+G3zlilJ/Tb8el50SDbxGGX2/1bqL3+U=";
+    hash = "sha256-xaZeOkfOhm1CL5ceu9g/Vlas4jpYoQDlGMEtACFY7PE=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ aiohttp ] ++ lib.optionals withVoice [ pynacl ];
+  dependencies = [
+    aiohttp
+    audioop-lts
+  ] ++ lib.optionals withVoice [ pynacl ];
 
   patchPhase = lib.optionalString withVoice ''
     substituteInPlace "discord/opus.py" \
