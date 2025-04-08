From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add tanya1866
Date: Tue, 08 Apr 2025 17:52:38 +0000
Message-ID: <397183.patch.a17269996591@nixpkgs.nixlore.dev>
In-Reply-To: <397183@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183/commits/a1726999659146a4d5018e22d212829c1b4bb6dc
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 7 +++++++
 pkgs/by-name/li/libhydrogen/package.nix | 7 +++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 74fec3f9b32a..13d769088138 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23540,6 +23540,13 @@
     githubId = 1901799;
     name = "Nathan van Doorn";
   };
+  tanya1866 = {
+    email = "tanyaarora@tutamail.com";
+    matrix = "@tanya1866:matrix.org";
+    github = "tanya1866";
+    githubId = 119473725;
+    name = "Tanya Arora";
+  };
   taranarmo = {
     email = "taranarmo@gmail.com";
     github = "taranarmo";
diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
index 822e682dac9a..eda73c73877d 100644
--- a/pkgs/by-name/li/libhydrogen/package.nix
+++ b/pkgs/by-name/li/libhydrogen/package.nix
@@ -30,8 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     "INCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
     "LIBRARY_INSTALL_DIR=${placeholder "out"}/lib"
     "PKGCONFIG_INSTALL_DIR=${placeholder "dev"}/lib/pkgconfig"
+    "lib"
   ];
 
+  checkTarget = "test";
+
   postInstall = ''
     mkdir -p "$dev/lib/pkgconfig"
     cat > "$dev/lib/pkgconfig/libhydrogen.pc" <<EOF
@@ -49,10 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     export LD_LIBRARY_PATH=$PWD:$LD_LIBRARY_PATH
   '';
 
-  checkPhase = ''
-    tests/tests
-  '';
-
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
