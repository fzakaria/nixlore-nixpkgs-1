From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: unstable-2023-08-13 -> 0-unstable-2025-04-25
Date: Sun, 04 May 2025 21:25:26 +0000
Message-ID: <404218.patch.c8ef2b704bc8@nixpkgs.nixlore.dev>
In-Reply-To: <404218@nixpkgs.nixlore.dev>
References: <404218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404218/commits/c8ef2b704bc89a69d5c5015c8faca6146e0e3570
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it add a trivial updater.
---
 pkgs/by-name/io/ioquake3/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 80afd46bc92b..466cb477fe5e 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -18,17 +18,18 @@
   makeDesktopItem,
   freetype,
   mumble,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "ioquake3";
-  version = "unstable-2023-08-13";
+  version = "0-unstable-2025-04-25";
 
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "ee950eb7b0e41437cc23a9943254c958da8a61ab";
-    sha256 = "sha256-NfhInwrtw85i2mnv7EtBrrpNaslaQaVhLNlK0I9aYto=";
+    rev = "10afd421f23876e03535bb1958eae8b76371565d";
+    hash = "sha256-5ByaIjmyndiliU5qnt62mj2CFByVv4M4+d3KBAgysck=";
   };
 
   nativeBuildInputs = [
@@ -83,6 +84,8 @@ stdenv.mkDerivation {
     })
   ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://ioquake3.org/";
     description = "Fast-paced 3D first-person shooter, a community effort to continue supporting/developing id's Quake III Arena";
