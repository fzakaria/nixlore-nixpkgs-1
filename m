From: "Jan-Erik Rediger" <janerik@fnordig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't mark tk as broken on Darwin
Date: Tue, 19 Nov 2024 11:06:01 +0000
Message-ID: <357222.patch.4e12985c5aa2@nixpkgs.nixlore.dev>
In-Reply-To: <357222@nixpkgs.nixlore.dev>
References: <357222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357222/commits/4e12985c5aa2af8f71a1cbf20a253a860376d2db
X-GitHub-Login: badboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 7a4b0a76d3b4..b7447590f2c6 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -86,7 +86,5 @@ tcl.mkTclDerivation {
     license = licenses.tcltk;
     platforms = platforms.all;
     maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin
-      && lib.elem (lib.versions.majorMinor tcl.version) ["8.5" "9.0"];
   };
 }
