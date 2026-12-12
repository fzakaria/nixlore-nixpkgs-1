From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libwmf: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:31 +0000
Message-ID: <601308.patch.1017b235ff88@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/1017b235ff889fe61841d75ef894681ea3db26c5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwmf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libwmf/package.nix b/pkgs/by-name/li/libwmf/package.nix
index 180dba8dca6d..fe5c0832fe2a 100644
--- a/pkgs/by-name/li/libwmf/package.nix
+++ b/pkgs/by-name/li/libwmf/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  bashNonInteractive,
   expat,
   freetype,
   glib,
@@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cQY0DFG+S35G7vblbBxWMTWFp8WqnpNSvjohQSLzijU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of libwmf-config and libwmf-fontmap
     zlib
     imagemagick
     libpng
