From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lftp: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:36:01 +0000
Message-ID: <601018.patch.e1a860a5a732@nixpkgs.nixlore.dev>
In-Reply-To: <601018@nixpkgs.nixlore.dev>
References: <601018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601018/commits/e1a860a5a732c4081c3e5456f057bf3dfebaaedc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lf/lftp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lf/lftp/package.nix b/pkgs/by-name/lf/lftp/package.nix
index 5c6f64733857..3126f833face 100644
--- a/pkgs/by-name/lf/lftp/package.nix
+++ b/pkgs/by-name/lf/lftp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   openssl,
   pkg-config,
   readline,
@@ -25,9 +26,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-lucZnXk1vjPPaxFh6VWyqrQKt37N8qGc6k/BGT9Fftw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of lftpget and the scripts in share/lftp
     openssl
     readline
     zlib
