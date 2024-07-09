From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unar: 1.10.7 -> 1.10.8
Date: Tue, 09 Jul 2024 09:18:10 +0000
Message-ID: <325790.patch.14ef7f785008@nixpkgs.nixlore.dev>
In-Reply-To: <325790@nixpkgs.nixlore.dev>
References: <325790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325790/commits/14ef7f785008728e99c2e7695ec618785e8a82ce
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unar/default.nix | 35 ++++++++++++++++++---------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
index 96090b88f6b2..445683555dc7 100644
--- a/pkgs/tools/archivers/unar/default.nix
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -15,18 +15,29 @@
 
 stdenv.mkDerivation rec {
   pname = "unar";
-  version = "1.10.7";
+  version = "1.10.8";
 
-  src = fetchFromGitHub {
-    owner = "MacPaw";
-    # the unar repo contains a shallow clone of both XADMaster and universal-detector
-    repo = "unar";
-    rev = "v${version}";
-    sha256 = "0p846q1l66k3rnd512sncp26zpv411b8ahi145sghfcsz9w8abc4";
-  };
+  srcs = [
+    (fetchFromGitHub rec {
+      owner = "MacPaw";
+      repo = "XADMaster";
+      name = repo;
+      rev = "v${version}";
+      hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
+    })
+    (fetchFromGitHub {
+      owner = "MacPaw";
+      repo = "universal-detector";
+      name = "UniversalDetector";
+      rev = "1.1";
+      hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
+    })
+  ];
 
-  postPatch =
-    if stdenv.hostPlatform.isDarwin then ''
+  postPatch = ''
+      substituteInPlace unar.m lsar.m \
+        --replace-fail "v1.10.7" "v${version}"
+    '' + (if stdenv.hostPlatform.isDarwin then ''
       substituteInPlace "./XADMaster.xcodeproj/project.pbxproj" \
         --replace "libstdc++.6.dylib" "libc++.1.dylib"
     '' else ''
@@ -40,7 +51,7 @@ stdenv.mkDerivation rec {
 
       # we need to build inside this directory as well, so we have to make it writeable
       chmod +w ../UniversalDetector -R
-    '';
+    '');
 
   buildInputs = [ bzip2 icu openssl wavpack zlib ] ++
     lib.optionals stdenv.hostPlatform.isLinux [ gnustep.base ] ++
@@ -63,7 +74,7 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
-  sourceRoot = "${src.name}/XADMaster";
+  sourceRoot = "XADMaster";
 
   installPhase = ''
     runHook preInstall
