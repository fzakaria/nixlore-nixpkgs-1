From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bicpl: unstable-2023-01-19 -> unstable-2024-05-14
Date: Tue, 14 May 2024 04:00:14 +0000
Message-ID: <311553.patch.4b103239d743@nixpkgs.nixlore.dev>
In-Reply-To: <311553@nixpkgs.nixlore.dev>
References: <311553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311553/commits/4b103239d743f36bb0c5fb9dec891a088a42a056
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/biology/bicpl/default.nix   | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/science/biology/bicpl/default.nix b/pkgs/development/libraries/science/biology/bicpl/default.nix
index 45d1b159d074..fd9e4f4003e0 100644
--- a/pkgs/development/libraries/science/biology/bicpl/default.nix
+++ b/pkgs/development/libraries/science/biology/bicpl/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   libminc,
   netpbm,
@@ -10,24 +9,16 @@
 
 stdenv.mkDerivation rec {
   pname = "bicpl";
-  version = "unstable-2023-01-19";
+  version = "unstable-2024-05-14";
 
   # master is not actively maintained, using develop and develop-apple branches
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = pname;
-    rev = "884b3ac8db945a17df51a325d29f49b825a61c3e";
-    hash = "sha256-zAA+hPwjMawQ1rJuv8W30EqKO+AI0aq9ybquBnKlzC0=";
+    rev = "7e1e791483cf135fe29b8eecd7a360aa892823ae";
+    hash = "sha256-SvbtPUfEYp3IGivG+5yFdJF904miyMk+s15zwW7e7b4=";
   };
 
-  patches = [
-    # fixes build by including missing time.h header
-    (fetchpatch {
-      url = "https://github.com/RaghavSood/bicpl/commit/3def4acd6bae61ff7a930ef8422ad920690382a6.patch";
-      hash = "sha256-VdAKuLWTZY7JriK1rexIiuj8y5ToaSEJ5Y+BbnfdYnI=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libminc
