From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscavmgr: add version test
Date: Sun, 15 Dec 2024 19:25:20 +0000
Message-ID: <365419.patch.5f3fe888943c@nixpkgs.nixlore.dev>
In-Reply-To: <365419@nixpkgs.nixlore.dev>
References: <365419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365419/commits/5f3fe888943c71e9c04a862d3377c288bbbc8d69
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscavmgr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/os/oscavmgr/package.nix b/pkgs/by-name/os/oscavmgr/package.nix
index 21a71ecbb42b..b71bf53b8549 100644
--- a/pkgs/by-name/os/oscavmgr/package.nix
+++ b/pkgs/by-name/os/oscavmgr/package.nix
@@ -7,6 +7,7 @@
   openxr-loader,
   pkg-config,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,6 +33,9 @@ rustPlatform.buildRustPackage rec {
     openxr-loader
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   postPatch = ''
     alvr_session=$(echo $cargoDepsCopy/alvr_session-*/)
     substituteInPlace "$alvr_session/build.rs" \
