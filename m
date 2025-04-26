From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsp: 1.9 -> 2.0
Date: Sat, 26 Apr 2025 01:57:16 +0000
Message-ID: <401926.patch.1a5a225a2b6c@nixpkgs.nixlore.dev>
In-Reply-To: <401926@nixpkgs.nixlore.dev>
References: <401926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401926/commits/1a5a225a2b6cf01b3badb77fd32e6780bdc042a2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsp/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ds/dsp/package.nix b/pkgs/by-name/ds/dsp/package.nix
index a6a69b34d8ae..f1b8169defd6 100644
--- a/pkgs/by-name/ds/dsp/package.nix
+++ b/pkgs/by-name/ds/dsp/package.nix
@@ -14,31 +14,21 @@
   ladspaH,
   libtool,
   libpulseaudio,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsp";
-  version = "1.9";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "bmc0";
     repo = "dsp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-S1pzVQ/ceNsx0vGmzdDWw2TjPVLiRgzR4edFblWsekY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WUH4+5v1wv6EXTOuRq9iVVZsXMt5DVrtgX8vLE7a8s8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
 
-  patches = [
-    # fix compatibility with ffmpeg7
-    # https://github.com/bmc0/dsp/commit/58a9d0c1f99f2d4c7fc51b6dbe563447ec60120f
-    (fetchpatch {
-      url = "https://github.com/bmc0/dsp/commit/58a9d0c1f99f2d4c7fc51b6dbe563447ec60120f.patch?full_index=1";
-      hash = "sha256-7WgJegDL9sVCRnRwm/f1ZZl2eiuRT5oAQaYoDLjEoqs=";
-    })
-  ];
-
   buildInputs = [
     fftw
     zita-convolver
