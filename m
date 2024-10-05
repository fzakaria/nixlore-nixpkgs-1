From: "Nabile Rahmani" <nabile13.pc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryujinx: archive.org tarball mirror for release-24.05
Date: Sat, 05 Oct 2024 18:56:07 +0000
Message-ID: <346714.patch.2275fa5b7a10@nixpkgs.nixlore.dev>
In-Reply-To: <346714@nixpkgs.nixlore.dev>
References: <346714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346714/commits/2275fa5b7a109b84e88d8b5c8e0d2cecaa85091b
X-GitHub-Login: Nabile-Rahmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes source builds for 24.05, as per [emilazy's request](https://github.com/NixOS/nixpkgs/pull/346694#pullrequestreview-2349880133).

Like on master, fetchzip requires the hash attribute to be explicit, double check it with `nix hash to-sri --type sha256 1vf4xwn1z7bfm7c49r2yydx3dqqzqwp0qgzq12m9yskqsj898d63`.
---
 pkgs/by-name/ry/ryujinx/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index 498d1b737cbd..305a1865c79d 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -1,7 +1,7 @@
 { lib
 , buildDotnetModule
 , dotnetCorePackages
-, fetchFromGitHub
+, fetchzip
 , libX11
 , libgdiplus
 , ffmpeg
@@ -28,11 +28,9 @@ buildDotnetModule rec {
   pname = "ryujinx";
   version = "1.1.1298"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
 
-  src = fetchFromGitHub {
-    owner = "Ryujinx";
-    repo = "Ryujinx";
-    rev = "a23d8cb92f3f1bb8dc144f4d9fb3fddee749feae";
-    sha256 = "1vf4xwn1z7bfm7c49r2yydx3dqqzqwp0qgzq12m9yskqsj898d63";
+  src = fetchzip {
+    url = "https://archive.org/download/ryujinx-a-23d-8cb-92f-3f-1bb-8dc-144f-4d-9fb-3fddee-749feae.tar/Ryujinx-a23d8cb92f3f1bb8dc144f4d9fb3fddee749feae.tar.gz";
+    sha256 = "sha256-wzSUkNR4ap+qCPg/DC7HH+M2evNe5ETYqW6dHyzvxO0=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
