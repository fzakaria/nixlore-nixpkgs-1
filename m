From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimv: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:11:23 +0000
Message-ID: <601301.patch.bf6f4ecbd900@nixpkgs.nixlore.dev>
In-Reply-To: <601301@nixpkgs.nixlore.dev>
References: <601301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601301/commits/bf6f4ecbd9001b48e0f5000429874d7d546c756b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/vimv/package.nix b/pkgs/by-name/vi/vimv/package.nix
index 724b36f5db31..001b3c6c80d1 100644
--- a/pkgs/by-name/vi/vimv/package.nix
+++ b/pkgs/by-name/vi/vimv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,6 +16,12 @@ stdenvNoCC.mkDerivation {
     sha256 = "1fsrfx2gs6bqx7wk7pgcji2i2x4alqpsi66aif4kqvnpqfhcfzjd";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/vimv, patched in installPhase
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -d $out/bin
     install $src/vimv $out/bin/vimv
