From: "Peter Collingbourne" <pcc@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-unwrapped: Move nasm to nativeBuildInputs
Date: Thu, 24 Apr 2025 01:22:44 +0000
Message-ID: <401287.patch.265bfbd502b9@nixpkgs.nixlore.dev>
In-Reply-To: <401287@nixpkgs.nixlore.dev>
References: <401287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401287/commits/265bfbd502b97af71d0e408c269a4045057825a0
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes cross compiling to x86.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index ff8cfa3e8240..f2692a647c97 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -398,6 +398,7 @@ buildStdenv.mkDerivation {
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ rsync ]
+    ++ lib.optionals stdenv.hostPlatform.isx86 [ nasm ]
     ++ lib.optionals crashreporterSupport [
       dump_syms
       patchelf
@@ -573,7 +574,6 @@ buildStdenv.mkDerivation {
       libGL
       libGLU
       libstartup_notification
-      nasm
       perl
       zip
     ]
