From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] _64gram: 1.2.13 -> 1.2.15
Date: Mon, 30 Nov 2026 02:27:42 +0000
Message-ID: <595331.patch.3d2eef4d6a1d@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/3d2eef4d6a1d82d540bd5b4922f3c18c7e862a77
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.13...v1.2.15

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.15
---
 pkgs/by-name/_6/_64gram/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 333fa0b33cc9..2fcb097b5d88 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   telegram-desktop,
   withWebkit ? true,
@@ -11,20 +10,16 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.13";
+    version = "1.2.15";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-hY3WBLNnmb5s4BtVBaQ+A6jNTEqN3k50EFxmpiZlkWQ=";
+      hash = "sha256-DqVvLH9Vwn80gFpF+ASzx2T4j/NCSDfAtcKNDhcs6N4=";
       fetchSubmodules = true;
     };
 
-    # Find the Swift SDK overlays needed by the translation provider.
-    # Remove after next release
-    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
-
     meta = {
       description = "Unofficial Telegram Desktop providing Windows 64bit build and extra features";
       license = lib.licenses.gpl3Only;
@@ -32,7 +27,7 @@ telegram-desktop.override {
       homepage = "https://github.com/TDesktop-x64/tdesktop";
       changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${version}";
       maintainers = with lib.maintainers; [ clot27 ];
-      mainProgram = "Telegram";
+      mainProgram = "64Gram";
     };
   });
 }
