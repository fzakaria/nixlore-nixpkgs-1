From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdcron: inline let binding
Date: Thu, 03 Jul 2025 15:18:42 +0000
Message-ID: <422118.patch.251330ee33b8@nixpkgs.nixlore.dev>
In-Reply-To: <422118@nixpkgs.nixlore.dev>
References: <422118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422118/commits/251330ee33b8f6778943a0f229c3c6425db9b84d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdcron/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mp/mpdcron/package.nix b/pkgs/by-name/mp/mpdcron/package.nix
index 91a535aec1f1..c7e2242a0867 100644
--- a/pkgs/by-name/mp/mpdcron/package.nix
+++ b/pkgs/by-name/mp/mpdcron/package.nix
@@ -18,12 +18,6 @@
   bundlerUpdateScript,
 }:
 
-let
-  gemEnv = bundlerEnv {
-    name = "mpdcron-bundle";
-    gemdir = ./.;
-  };
-in
 stdenv.mkDerivation {
   pname = "mpdcron";
   version = "20161228";
@@ -32,7 +26,7 @@ stdenv.mkDerivation {
     owner = "alip";
     repo = "mpdcron";
     rev = "e49e6049b8693d31887c538ddc7b19f5e8ca476b";
-    sha256 = "0vdksf6lcgmizqr5mqp0bbci259k0dj7gpmhx32md41jlmw5skaw";
+    hash = "sha256-XE1deKUykFbF6LDed2QDMxUR2Vrg4loy/rE+Ro3Ts20=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +41,10 @@ stdenv.mkDerivation {
     libmpdclient
     curl
     sqlite
-    gemEnv.wrappedRuby
+    (bundlerEnv {
+      name = "mpdcron-bundle";
+      gemdir = ./.;
+    }).wrappedRuby
     libnotify
   ];
 
