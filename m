From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] spotify-cli: use buildPythonApplication
Date: Sat, 27 Jan 2024 20:22:42 +0000
Message-ID: <284327.patch.40ed4b24cc7f@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/40ed4b24cc7ff3d929e4aa589e81234845aa2d76
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index 28ee092c8d98..e47866c874be 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -1,6 +1,6 @@
-{ lib, python3Packages, fetchFromGitHub, buildPythonPackage }:
+{ lib, python3Packages, fetchFromGitHub, buildPythonApplication }:
 
-buildPythonPackage rec {
+buildPythonApplication rec {
   pname = "spotify-cli";
   version = "0.3.12";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6197893c2573..43c74a4aa472 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13484,7 +13484,7 @@ with pkgs;
   spotdl = callPackage ../tools/audio/spotdl { };
 
   spotify-cli = callPackage ../by-name/sp/spotify-cli/package.nix {
-    inherit (python3Packages) buildPythonPackage;
+    inherit (python3Packages) buildPythonApplication;
   };
 
   squashfsTools = callPackage ../tools/filesystems/squashfs { };
