From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selinux-python: fix build
Date: Sat, 23 Nov 2024 15:58:43 +0000
Message-ID: <358475.patch.d649d265bcae@nixpkgs.nixlore.dev>
In-Reply-To: <358475@nixpkgs.nixlore.dev>
References: <358475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358475/commits/d649d265bcae2bd99eba1199896047f344f26735
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0737854824944bea37050fcfcbe529307d2e1d4)
---
 pkgs/by-name/se/selinux-python/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index c2d91104bf4f..2211db1c38b1 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -15,7 +15,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ python3 python3.pkgs.wrapPython ];
+  nativeBuildInputs = [
+    python3
+    python3.pkgs.distutils
+    python3.pkgs.wrapPython
+  ];
   buildInputs = [ libsepol ];
   propagatedBuildInputs = [ libselinux libsemanage setools python3.pkgs.ipy ];
 
