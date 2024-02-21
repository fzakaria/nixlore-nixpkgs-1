From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.vispy: use OpenGL.framework on Darwin
Date: Wed, 21 Feb 2024 12:26:35 +0000
Message-ID: <290421.patch.48d86441f265@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421/commits/48d86441f265ff480c90a0165680dad220f5aa17
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vispy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
index 36833c75ff48..e5bac31c47ad 100644
--- a/pkgs/development/python-modules/vispy/default.nix
+++ b/pkgs/development/python-modules/vispy/default.nix
@@ -35,7 +35,9 @@ buildPythonPackage rec {
     (substituteAll {
       src = ./library-paths.patch;
       fontconfig = "${fontconfig.lib}/lib/libfontconfig${stdenv.hostPlatform.extensions.sharedLibrary}";
-      gl = "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
+      gl = if stdenv.isDarwin
+        then "/System/Library/Frameworks/OpenGL.framework/Versions/Current/OpenGL"
+        else "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
 
