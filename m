From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] spotify-cli: simplify
Date: Sat, 27 Jan 2024 20:22:48 +0000
Message-ID: <284327.patch.a77b1604d9a8@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/a77b1604d9a8ae25b324f4c8bb500cac5e9cc614
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix         | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index ef47f5eee74b..b222b6ed2a88 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -1,6 +1,6 @@
-{ lib, python3Packages, fetchFromGitHub, buildPythonApplication }:
+{ lib, python3Packages, fetchFromGitHub }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "spotify-cli";
   version = "0.3.12";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43c74a4aa472..c25c85f04cdf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13483,10 +13483,6 @@ with pkgs;
 
   spotdl = callPackage ../tools/audio/spotdl { };
 
-  spotify-cli = callPackage ../by-name/sp/spotify-cli/package.nix {
-    inherit (python3Packages) buildPythonApplication;
-  };
-
   squashfsTools = callPackage ../tools/filesystems/squashfs { };
 
   squashfs-tools-ng = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/squashfs-tools-ng { };
