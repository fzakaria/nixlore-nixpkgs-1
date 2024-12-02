From: "Eli Hedges" <ehedges03@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: fix reference to ffmpeg in patch
Date: Mon, 02 Dec 2024 11:18:18 +0000
Message-ID: <361055.patch.7c310bd122f5@nixpkgs.nixlore.dev>
In-Reply-To: <361055@nixpkgs.nixlore.dev>
References: <361055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361055/commits/7c310bd122f5be8ce441eb8425be57c122e181c8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 025394c3f67caab255ac69ae2fe8195b0e478664)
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
