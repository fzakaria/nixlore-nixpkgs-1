From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmanette: fix cross compilation
Date: Fri, 16 May 2025 16:00:54 +0000
Message-ID: <407662.patch.0f1cd560b660@nixpkgs.nixlore.dev>
In-Reply-To: <407662@nixpkgs.nixlore.dev>
References: <407662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407662/commits/0f1cd560b66008babd603191b0df874a8d22e988
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmanette/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libmanette/package.nix b/pkgs/by-name/li/libmanette/package.nix
index 19fb8adb4a12..54380dfcce70 100644
--- a/pkgs/by-name/li/libmanette/package.nix
+++ b/pkgs/by-name/li/libmanette/package.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SLNJJnGA8dw01AWp4ekLoW8FShnOkHkw5nlJPZEeodg=";
   };
 
+  depsBuildBuild = lib.optionals withIntrospection [
+    pkg-config
+  ];
+
   nativeBuildInputs =
     [
       meson
@@ -68,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  strictDeps = true;
 
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
