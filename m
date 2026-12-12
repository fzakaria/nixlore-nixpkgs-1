From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] wv: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:35 +0000
Message-ID: <601308.patch.6a8edddc8afc@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/6a8edddc8afc55feb29884aab367a56ceecb2c84
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wv/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wv/wv/package.nix b/pkgs/by-name/wv/wv/package.nix
index befbfe6a22e6..e2308f8ae52d 100644
--- a/pkgs/by-name/wv/wv/package.nix
+++ b/pkgs/by-name/wv/wv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   zlib,
   imagemagick,
   libpng,
@@ -25,11 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xcC+/M1EzFqQFeF5Dw9qd8VIy7r8JdKMp2X/GHkFiPA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of wvHtml, wvText and other scripts
     zlib
     imagemagick
     libpng
