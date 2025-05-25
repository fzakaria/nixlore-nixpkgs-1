From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zix: 0.4.2 -> 0.6.2
Date: Sun, 25 May 2025 06:04:45 +0000
Message-ID: <410716.patch.72567ad7eef2@nixpkgs.nixlore.dev>
In-Reply-To: <410716@nixpkgs.nixlore.dev>
References: <410716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410716/commits/72567ad7eef2155f862adf2c22f756b3e937578f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/drobilla/zix/-/compare/v0.4.2...v0.6.2?from_project_id=14889806
---
 pkgs/by-name/zi/zix/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zi/zix/package.nix b/pkgs/by-name/zi/zix/package.nix
index 30df1154459d..4aefc8fbecb2 100644
--- a/pkgs/by-name/zi/zix/package.nix
+++ b/pkgs/by-name/zi/zix/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -10,25 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "zix";
-  version = "0.4.2";
+  version = "0.6.2";
 
   src = fetchFromGitLab {
     owner = "drobilla";
     repo = "zix";
     rev = "v${version}";
-    hash = "sha256-nMm3Mdqc4ncCae8SoyGxZYURzmXLNcp1GjsSExfB6x4=";
+    hash = "sha256-1fdW014QKvTYHaEmDsivUVPzF/vZgnW3Srk6edp6G1o=";
   };
 
-  patches = [
-    # clang-16 support on Darwin:
-    #   https://gitlab.com/drobilla/zix/-/issues/3
-    (fetchpatch {
-      name = "darwin-sync.patch";
-      url = "https://gitlab.com/drobilla/zix/-/commit/a6f804073de1f1e626464a9dd0a169fd3f69fdff.patch";
-      hash = "sha256-ZkDPjtUzIyqnYarQR+7aCj7S/gSngbd6d75aRT+h7Ww=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
