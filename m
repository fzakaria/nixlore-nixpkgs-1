From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata: Update ffmpeg-next dependency
Date: Fri, 15 Nov 2024 21:12:16 +0000
Message-ID: <356282.patch.d2860957b215@nixpkgs.nixlore.dev>
In-Reply-To: <356282@nixpkgs.nixlore.dev>
References: <356282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356282/commits/d2860957b21500d8b96e2f4b702e9de2b39cc7d4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/zmwangx/metadata/pull/11

(cherry picked from commit b45392ecb998cf3d2aea426ac629f52af986dc2c)
---
 pkgs/by-name/me/metadata/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
index 03e8666009e4..d9d71da65087 100644
--- a/pkgs/by-name/me/metadata/package.nix
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , pkg-config
 , ffmpeg
 , rustPlatform
@@ -14,11 +15,11 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "zmwangx";
     repo = "metadata";
-    rev = "v${version}";
-    hash = "sha256-OFWdCV9Msy/mNaSubqoJi4tBiFqL7RuWWQluSnKe4fU=";
+    rev = "ec9614cfa64ffc95d74e4b19496ebd9b026e692b";
+    hash = "sha256-ugirYg3l+zIfKAqp2smLgG99mX9tsy9rmGe6lFAwx5o=";
   };
 
-  cargoHash = "sha256-F5jXS/W600nbQtu1FD4+DawrFsO+5lJjvAvTiFKT840=";
+  cargoHash = "sha256-OMm39sgbq2wTRJTVoCf5imJe3hmf+Djq9w9tzKBrkIM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -27,6 +28,14 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
+  cargoPatches = [
+    (fetchpatch {
+      name = "update-crate-ffmpeg-next-version.patch";
+      url = "https://github.com/myclevorname/metadata/commit/a1bc9f53d9aa0aeb17cbb530a1da1de4fdf85328.diff";
+      hash = "sha256-LEwOK1UFUwLZhqLnoUor5CSOwz4DDjNFMnMOGq1S1Sc=";
+    })
+  ];
+
   postBuild = ''
     a2x --doctype manpage --format manpage man/metadata.1.adoc
   '';
