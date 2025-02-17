From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flashprog: Apply patch for fixing compiler warnings
Date: Mon, 17 Feb 2025 22:47:13 +0000
Message-ID: <382965.patch.b730dd391786@nixpkgs.nixlore.dev>
In-Reply-To: <382965@nixpkgs.nixlore.dev>
References: <382965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382965/commits/b730dd39178612dff6f26c7333dd1ee5dcbf137b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the original commit message:

Some toolchains complain that this shadows the global from <getopt.h>.
Alas,  toolchains seem inconsistent in the decision when to warn about
shadowing of globals from system headers and when not to.  Hence, just
rename `optarg' -> `opt_arg'.

Fixes compiler warnings on Darwin and enables building.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index d3063aa97ff0..67c5805073a2 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -1,5 +1,6 @@
 {
   fetchgit,
+  fetchpatch,
   lib,
   libftdi1,
   libgpiod,
@@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-S+UKDtpKYenwm+zR+Bg8HHxb2Jr7mFHAVCZdZTqCyRQ=";
   };
 
+  patches = [
+    # fixes compiler warnings on Darwin
+    (fetchpatch {
+      url = "https://review.sourcearcade.org/changes/flashprog~309/revisions/2/patch?download";
+      hash = "sha256-eiEenR8+CHCJcNx9YY09I7gxRGUQWmaQlmXtykvXyMU=";
+      decode = "base64 -d";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
