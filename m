From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] get_iplayer: add basic version test
Date: Mon, 05 May 2025 08:16:58 +0000
Message-ID: <404307.patch.38f704a0b49a@nixpkgs.nixlore.dev>
In-Reply-To: <404307@nixpkgs.nixlore.dev>
References: <404307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404307/commits/38f704a0b49aa96c2797ed5819c93e845e8aeda8
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/get_iplayer/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ge/get_iplayer/package.nix b/pkgs/by-name/ge/get_iplayer/package.nix
index 6c2c2b4340a3..811f18801919 100644
--- a/pkgs/by-name/ge/get_iplayer/package.nix
+++ b/pkgs/by-name/ge/get_iplayer/package.nix
@@ -8,6 +8,8 @@
   perl,
   atomicparsley,
   ffmpeg,
+  testers,
+  get_iplayer,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -56,6 +58,12 @@ perlPackages.buildPerlPackage rec {
     shortenPerlShebang $out/bin/.get_iplayer-wrapped
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = get_iplayer;
+    command = "HOME=$(mktemp -d) get_iplayer --help";
+    version = "v${version}";
+  };
+
   meta = with lib; {
     description = "Downloads TV and radio programmes from BBC iPlayer and BBC Sounds";
     mainProgram = "get_iplayer";
