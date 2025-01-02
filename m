From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Thu, 02 Jan 2025 07:36:31 +0000
Message-ID: <369729.c2567377713@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2567377713
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make the package version compliant and ready for strictDeps (#178468):
```diff
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 1dcfc55254cd..d013f52b10df 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -56,12 +56,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "orca-slicer";
-  version = "2f55dd7cfe3e3d2c41fdd73dddc31f1c5dcbdf83";
+  version = "2.2.0-unstable-2025-01-01";
 
   src = fetchFromGitHub {
     owner = "SoftFever";
     repo = "OrcaSlicer";
-    rev = version;
+    rev = "2f55dd7cfe3e3d2c41fdd73dddc31f1c5dcbdf83";
     hash = "sha256-2JHGNVKLJ5aJlcS0KCdegrTmj80utT5sfKO6XlG9blg=";
   };
 
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     wrapGAppsHook3
+    wxGTK'
   ];
 
   buildInputs =
```
