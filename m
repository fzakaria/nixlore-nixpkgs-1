From: "huggy" <i@huggy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mp4fpsmod: fmt
Date: Sat, 10 Aug 2024 08:14:19 +0000
Message-ID: <333632.patch.a3a66c09dbd0@nixpkgs.nixlore.dev>
In-Reply-To: <333632@nixpkgs.nixlore.dev>
References: <333632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333632/commits/a3a66c09dbd0342d4250f759753363fe4f531acc
X-GitHub-Login: makeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4fpsmod/package.nix | 30 +++++++++++----------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
index 23f3fb6a7c51..3d56afcc65dd 100644
--- a/pkgs/by-name/mp/mp4fpsmod/package.nix
+++ b/pkgs/by-name/mp/mp4fpsmod/package.nix
@@ -1,44 +1,38 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, ...
-} @ args:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, ... }@args:
 
 stdenv.mkDerivation rec {
   pname = "mp4fpsmod";
   version = "0.27";
 
-  src = fetchFromGitHub ({
+  src = fetchFromGitHub {
     owner = "nu774";
     repo = "mp4fpsmod";
     rev = "v${version}";
     sha256 = "sha256-87gcike8zIRkkXRBC5bUIZtgsbVyghPqV3Ni87EaK2s";
-  });
+  };
 
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
+  nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
 
   preConfigure = ''
-  ./bootstrap.sh
+    ./bootstrap.sh
   '';
 
   patches = [ ./c++11.patch ];
 
   meta = with lib; {
     description = "Tiny mp4 time code editor";
-    longDescription = "Tiny mp4 time code editor. You can use this for changing fps, delaying audio tracks, executing DTS compression, extracting time codes of mp4.";
+    longDescription =
+      "Tiny mp4 time code editor. You can use this for changing fps, delaying audio tracks, executing DTS compression, extracting time codes of mp4.";
     homepage = "https://github.com/nu774/mp4fpsmod";
-    license = with lib.licenses; [
+    license = [
       # All files are distributed as Public Domain, except for the followings:
-      "MPL-1.1" #mp4v2
-      "BSL-1.0" #Boost
-      "BSD-2-Clause" #FreeBSD CVS
+      "MPL-1.1" # mp4v2
+      "BSL-1.0" # Boost
+      "BSD-2-Clause" # FreeBSD CVS
     ];
     platforms = platforms.all;
     maintainers = with lib.maintainers; [ huggy ];
   };
-}
\ No newline at end of file
+}
