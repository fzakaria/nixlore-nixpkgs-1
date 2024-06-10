From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rshim-user-space: 2.0.20 -> 2.0.32
Date: Mon, 10 Jun 2024 09:39:35 +0000
Message-ID: <318746.patch.4c2bb2fa60bf@nixpkgs.nixlore.dev>
In-Reply-To: <318746@nixpkgs.nixlore.dev>
References: <318746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318746/commits/4c2bb2fa60bfd517d45fc6d843159a34c959a507
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable changes:
- increased robustness on reboots
- better support for Bluefield 3

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/tools/misc/rshim-user-space/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/rshim-user-space/default.nix b/pkgs/tools/misc/rshim-user-space/default.nix
index 329c572967a9..80d9b6adf516 100644
--- a/pkgs/tools/misc/rshim-user-space/default.nix
+++ b/pkgs/tools/misc/rshim-user-space/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rshim-user-space";
-  version = "2.0.20";
+  version = "2.0.32";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = pname;
     rev = "rshim-${version}";
-    hash = "sha256-zm1cMTna9o8edl0M7tjUhbnElbUkQZSkh3KOI6tbE6I=";
+    hash = "sha256-GF7cKIf72EYRBRb6d3IWONE7YJwohTLKF1RGdDMTG6c=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +36,10 @@ stdenv.mkDerivation rec {
     fuse
   ];
 
+  prePatch = ''
+    patchShebangs scripts/bfb-install
+  '';
+
   strictDeps = true;
 
   preConfigure = "./bootstrap.sh";
