From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano: fix cross compilation, enable strictDeps
Date: Tue, 08 Apr 2025 04:09:38 +0000
Message-ID: <396996.patch.6afc61c61288@nixpkgs.nixlore.dev>
In-Reply-To: <396996@nixpkgs.nixlore.dev>
References: <396996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396996/commits/6afc61c612885b9dfdf594f34b0558471f3afbca
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nano/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index a421c33c44d7..d0b543fa0a37 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -46,11 +46,15 @@ stdenv.mkDerivation rec {
     "info"
   ];
 
-  configureFlags = [
-    "--sysconfdir=/etc"
-    (lib.enableFeature enableNls "nls")
-    (lib.enableFeature enableTiny "tiny")
-  ];
+  configureFlags =
+    [
+      "--sysconfdir=/etc"
+      (lib.enableFeature enableNls "nls")
+      (lib.enableFeature enableTiny "tiny")
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "gl_cv_func_strcasecmp_works=yes"
+    ];
 
   postInstall =
     if enableTiny then
@@ -61,6 +65,7 @@ stdenv.mkDerivation rec {
       '';
 
   enableParallelBuilding = true;
+  strictDeps = true;
 
   passthru = {
     tests = {
