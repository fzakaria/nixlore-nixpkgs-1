From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.mpvqt: 1.0.1 -> 1.1.1
Date: Fri, 09 May 2025 02:12:18 +0000
Message-ID: <405448.patch.7df9b5ff9aa3@nixpkgs.nixlore.dev>
In-Reply-To: <405448@nixpkgs.nixlore.dev>
References: <405448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405448/commits/7df9b5ff9aa397cbe37331e0db800447185cb05a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://invent.kde.org/libraries/mpvqt/-/compare/v1.0.1...v1.1.1
---
 pkgs/kde/misc/mpvqt/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/misc/mpvqt/default.nix b/pkgs/kde/misc/mpvqt/default.nix
index 9c3940af4660..c70e01e0c0cf 100644
--- a/pkgs/kde/misc/mpvqt/default.nix
+++ b/pkgs/kde/misc/mpvqt/default.nix
@@ -4,22 +4,27 @@
   fetchFromGitLab,
   mpv-unwrapped,
   qtdeclarative,
+  qtbase,
 }:
+
 mkKdeDerivation rec {
   pname = "mpvqt";
-  version = "1.0.1";
+  version = "1.1.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "mpvqt";
-    rev = "v${version}";
-    hash = "sha256-baVTyz3sXfQC7NEO2VoN0bhXpgkKjclwrFN/CLsuoC0=";
+    tag = "v${version}";
+    hash = "sha256-qscubUiej/OqQI+V9gxQb7eVa3L2FJ5koqgXFoBw8tU=";
   };
 
   extraBuildInputs = [ qtdeclarative ];
+
   extraPropagatedBuildInputs = [ mpv-unwrapped ];
 
+  extraCmakeFlags = [ "-DQt6_DIR=${qtbase}/lib/cmake/Qt6" ];
+
   meta.license = with lib.licenses; [
     bsd2
     bsd3
