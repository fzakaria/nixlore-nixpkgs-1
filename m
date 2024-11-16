From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk-rs: add passthru.tests.version
Date: Sat, 16 Nov 2024 04:39:00 +0000
Message-ID: <356356.patch.889eae69e49e@nixpkgs.nixlore.dev>
In-Reply-To: <356356@nixpkgs.nixlore.dev>
References: <356356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356356/commits/889eae69e49e6d053a5a3d61fcaa7ff0fbe5dab0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/gurk-rs/default.nix       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
index ae7001fe7bf9..d9b2a7d16340 100644
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
@@ -7,6 +7,8 @@
 , pkgsBuildHost
 , openssl
 , pkg-config
+, testers
+, gurk-rs
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -48,6 +50,10 @@ rustPlatform.buildRustPackage rec {
 
   useNextest = true;
 
+  passthru.tests.version = testers.testVersion {
+    package = gurk-rs;
+  };
+
   meta = with lib; {
     description = "Signal Messenger client for terminal";
     mainProgram = "gurk";
