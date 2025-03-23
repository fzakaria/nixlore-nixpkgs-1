From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xrizer: link libGLX
Date: Sun, 23 Mar 2025 21:00:53 +0000
Message-ID: <392511.patch.9b37c18493d0@nixpkgs.nixlore.dev>
In-Reply-To: <392511@nixpkgs.nixlore.dev>
References: <392511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392511/commits/9b37c18493d00b561cc339a215911ccb4345a19c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/xr/xrizer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index a943e85855c3..eed6a26fbf79 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  libGL,
   libxkbcommon,
   nix-update-script,
   openxr-loader,
@@ -38,6 +39,8 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     substituteInPlace Cargo.toml \
       --replace-fail 'features = ["static"]' 'features = ["linked"]'
+    substituteInPlace src/graphics_backends/gl.rs \
+      --replace-fail 'libGLX.so.0' '${lib.getLib libGL}/lib/libGLX.so.0'
   '';
 
   postInstall = ''
