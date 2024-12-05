From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildNodePackage: enable strictDeps
Date: Thu, 05 Dec 2024 18:11:51 +0000
Message-ID: <362151.patch.e0705250d2b9@nixpkgs.nixlore.dev>
In-Reply-To: <362151@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151/commits/e0705250d2b9b192aa0ee430d61e4039c91d1f55
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-env.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index 4154ce72634c..f5a9db742566 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -540,16 +540,17 @@ let
     in
     stdenv.mkDerivation (
       {
-        name = "${name}${if version == null then "" else "-${version}"}";
+        name = name + lib.optionalString (version != null) "-${version}";
+        strictDeps = true;
         buildInputs =
-          [
-            tarWrapper
-            python
-            nodejs
-          ]
+          [ tarWrapper ]
           ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
           ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
           ++ buildInputs;
+        propagatedNativeBuildInputs = [
+          nodejs
+          python
+        ];
 
         inherit nodejs;
 
