From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mapserver: add a passthru.updateScript
Date: Tue, 24 Sep 2024 13:01:47 +0000
Message-ID: <344208.patch.ae21ac9b54b3@nixpkgs.nixlore.dev>
In-Reply-To: <344208@nixpkgs.nixlore.dev>
References: <344208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344208/commits/ae21ac9b54b3ab3b8f401965719fdeaa218e6215
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapserver/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
index 5d1739d07c07..823372e5e70b 100644
--- a/pkgs/by-name/ma/mapserver/package.nix
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -2,6 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  writeScript,
+  common-updater-scripts,
+  coreutils,
 
   withPython ? true,
 
@@ -81,6 +84,16 @@ stdenv.mkDerivation rec {
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
   ] ++ lib.optional withPython "-DWITH_PYTHON=ON";
 
+  passthru.updateScript = writeScript "update.sh" ''
+     #! ${stdenv.shell}
+     set -o errexit
+     set -x
+     # mapserver tags are: rel-MAJOR-MINOR-PATCH
+     # occasionnally, there are rel-MAJOR-MINOR-PATCH-betaN
+     version=$(${common-updater-scripts}/bin/list-git-tags --url=https://github.com/mapserver/mapserver | sed -E -n  "s/rel-([0-9])+-([0-9])+-([0-9])+$/\1.\2.\3/p" | sort --version-sort --reverse | head -n1)
+    ${common-updater-scripts}/bin/update-source-version mapserver "$version"
+  '';
+
   meta = with lib; {
     description = "Platform for publishing spatial data and interactive mapping applications to the web";
     homepage = "https://mapserver.org/";
