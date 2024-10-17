From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkvtoolnix: fix build by backporting patch
Date: Thu, 17 Oct 2024 14:48:19 +0000
Message-ID: <349297.patch.f0dce5f0ba46@nixpkgs.nixlore.dev>
In-Reply-To: <349297@nixpkgs.nixlore.dev>
References: <349297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349297/commits/f0dce5f0ba4611c8e65a64ff060d7a72699213ef
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by Qt upgrade, upstream fix is merged but not yet
released.
---
 pkgs/applications/video/mkvtoolnix/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
index 7d4ced909df6..54fa98268a6f 100644
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ b/pkgs/applications/video/mkvtoolnix/default.nix
@@ -8,6 +8,7 @@
 , cmark
 , docbook_xsl
 , expat
+, fetchpatch2
 , file
 , flac
 , fmt
@@ -58,6 +59,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-UU57ZgH1sxCXspwfKXScw08aJYiv+k526U8q8N1tA+4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://gitlab.com/mbunkus/mkvtoolnix/-/commit/fc83003f541ac690fe308c3f4ac36e62814a40db.diff";
+      hash = "sha256-HOS79g5xm70upV5Okv1COEg0SanXs7brRRB59Ofx5HA=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     docbook_xsl
