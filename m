From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fplll: 5.4.5 -> 5.5.0
Date: Sat, 08 Feb 2025 14:51:28 +0000
Message-ID: <380381.patch.21382d8a87c4@nixpkgs.nixlore.dev>
In-Reply-To: <380381@nixpkgs.nixlore.dev>
References: <380381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380381/commits/21382d8a87c459b4a2f4715db186f855f75d840c
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fplll/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/fplll/default.nix b/pkgs/development/libraries/fplll/default.nix
index aa27ad68e4f2..b00ba47bbe29 100644
--- a/pkgs/development/libraries/fplll/default.nix
+++ b/pkgs/development/libraries/fplll/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   gettext,
   autoreconfHook,
@@ -12,22 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "fplll";
-  version = "5.4.5";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "fplll";
     repo = "fplll";
     rev = version;
-    sha256 = "sha256-taSS7jpVyjVfNe6kSuUDXMD2PgKmtG64V5MjZyQzorI=";
+    sha256 = "sha256-WvjXaCnUMioSmLlWmLV673mhRjnF+8DU9MqgUmBgaFQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/fplll/fplll/commit/317cf70893eebfb2625da12e5377189908c36240.diff";
-      sha256 = "sha256-GbYSolBgv/he4QzjuRFdg93wHJABVHvA9x3PjpJTSRE=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     gettext
