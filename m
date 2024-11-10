From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbytesize: fix cross compilation
Date: Sun, 10 Nov 2024 01:40:48 +0000
Message-ID: <354886.patch.d2bde715f228@nixpkgs.nixlore.dev>
In-Reply-To: <354886@nixpkgs.nixlore.dev>
References: <354886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354886/commits/d2bde715f2289bb604fb825e9d27f587f4d291d0
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libbytesize python module imports a shared object, which only works so
long as it's imported on the same architecture it was built for.
hence, do the import check as part of `installCheckPhase` where it can
be enabled more selectively.
---
 pkgs/by-name/li/libbytesize/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
index 5928f4c9a7ed..2e29b8b29906 100644
--- a/pkgs/by-name/li/libbytesize/package.nix
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     pkg-config
     python3Packages.python
+  ];
+
+  nativeInstallCheckInputs = [
     python3Packages.pythonImportsCheckHook
   ];
 
@@ -51,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
   ];
 
+  doInstallCheck = true;
   strictDeps = true;
 
   postInstall = ''
