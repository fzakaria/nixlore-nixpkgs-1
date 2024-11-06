From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abiword: 3.0.5 -> 3.0.6
Date: Wed, 06 Nov 2024 18:38:19 +0000
Message-ID: <354064.patch.a56faabb779a@nixpkgs.nixlore.dev>
In-Reply-To: <354064@nixpkgs.nixlore.dev>
References: <354064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354064/commits/a56faabb779ad3b8e7a494c10433753fb8b92789
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abiword/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ab/abiword/package.nix b/pkgs/by-name/ab/abiword/package.nix
index 9e9765b036a6..f960a41531a3 100644
--- a/pkgs/by-name/ab/abiword/package.nix
+++ b/pkgs/by-name/ab/abiword/package.nix
@@ -25,24 +25,16 @@
 
 stdenv.mkDerivation rec {
   pname = "abiword";
-  version = "3.0.5";
+  version = "3.0.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "AbiWord";
     rev = "refs/tags/release-${version}";
-    hash = "sha256-Z55qPm4MYwbG8bvXpX2TH8bxQaJjvb3Em1ymM1XwGqo=";
+    hash = "sha256-PPK4O+NKXdl7DKPOgGlVyCFTol8hhmtq0wdTTtwKQ/4=";
   };
 
-  patches = [
-    # Fix build with libxml2 2.12
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/World/AbiWord/-/commit/2a06be6a10a0718f8a3d8e00c317f5042c99a467.patch";
-      hash = "sha256-vfh81tGXe9dgnjcAtoWHOK8CtW7MZ75FFjnfKTkiKkk=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook269
     autoconf-archive
