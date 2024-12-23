From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pfetch: 0.6.0 -> 1.7.0
Date: Mon, 23 Dec 2024 07:26:19 +0000
Message-ID: <367570.patch.36e0d114c2de@nixpkgs.nixlore.dev>
In-Reply-To: <367570@nixpkgs.nixlore.dev>
References: <367570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367570/commits/36e0d114c2deee07e6d9d7cca8c776e445f9e11e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pf/pfetch/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index 3dbb2865ce42..1b8bf64834a2 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -1,18 +1,18 @@
 {
-  stdenvNoCC,
   lib,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "pfetch";
-  version = "0.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
-    owner = "dylanaraps";
+    owner = "Un1q32";
     repo = "pfetch";
-    rev = version;
-    sha256 = "06z0k1naw3k052p2z7241lx92rp5m07zlr0alx8pdm6mkc3c4v8f";
+    tag = version;
+    hash = "sha256-omI1Y1UKxSkg1QUd/GHHuGBwxfNOtxqYpzPbJdG7j3A=";
   };
 
   dontBuild = true;
@@ -21,12 +21,13 @@ stdenvNoCC.mkDerivation rec {
     install -Dm755 -t $out/bin pfetch
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Pretty system information tool written in POSIX sh";
-    homepage = "https://github.com/dylanaraps/pfetch";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ equirosa ];
+    homepage = "https://github.com/Un1q32/pfetch";
+    changelog = "https://github.com/Un1q32/pfetch/releases/tag/${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ equirosa ];
     mainProgram = "pfetch";
   };
 }
