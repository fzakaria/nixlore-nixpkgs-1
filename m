From: "Eli Hedges" <ehedges03@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: fix reference to ffmpeg in patch
Date: Sat, 09 Nov 2024 21:49:03 +0000
Message-ID: <354862.patch.025394c3f67c@nixpkgs.nixlore.dev>
In-Reply-To: <354862@nixpkgs.nixlore.dev>
References: <354862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354862/commits/025394c3f67caab255ac69ae2fe8195b0e478664
X-GitHub-Login: ehedges03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index 293f000a09ba..b19dd9422f06 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -15,6 +15,7 @@
   cmake,
   darwin,
   gitUpdater,
+  ffmpeg,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
@@ -52,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (substituteAll {
-      inherit mlt;
+      inherit mlt ffmpeg;
       src = ./fix-mlt-ffmpeg-path.patch;
     })
   ];
