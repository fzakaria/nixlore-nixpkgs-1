From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazysql: add passthru.tests.version
Date: Mon, 04 Nov 2024 14:49:55 +0000
Message-ID: <353654.patch.b8b9db3767a0@nixpkgs.nixlore.dev>
In-Reply-To: <353654@nixpkgs.nixlore.dev>
References: <353654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353654/commits/b8b9db3767a02917803755398d6b64c646f7b485
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address previous issues where lazygit incorrectly reported its version as
"dev," this commit introduces `passthru.tests.version` for lazysql. This test
verifies that the version command for lazysql (`lazysql version`) correctly
reports the expected version.
---
 pkgs/by-name/la/lazysql/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index f04de04f2d83..dc3ecec1acc8 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -2,6 +2,8 @@
 , stdenv
 , buildGoModule
 , fetchFromGitHub
+, testers
+, lazysql
 , xorg ? null
 , darwin ? null
 }:
@@ -25,6 +27,11 @@ buildGoModule rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ xorg.libX11 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
 
+  passthru.tests.version = testers.testVersion {
+    package = lazysql;
+    command = "lazysql version";
+  };
+
   meta = with lib; {
     description = "A cross-platform TUI database management tool written in Go";
     homepage = "https://github.com/jorgerojas26/lazysql";
