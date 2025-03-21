From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mono: prefer replace-fail
Date: Fri, 21 Mar 2025 22:01:15 +0000
Message-ID: <391966.patch.bf6a2d24fbd1@nixpkgs.nixlore.dev>
In-Reply-To: <391966@nixpkgs.nixlore.dev>
References: <391966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391966/commits/bf6a2d24fbd142cf0f8b69145f70f37bae43350a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
index b84d8a6f574f..56547ece52e6 100644
--- a/pkgs/development/compilers/mono/generic.nix
+++ b/pkgs/development/compilers/mono/generic.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
   # Patch all the necessary scripts
   preBuild = ''
     makeFlagsArray=(INSTALL=`type -tp install`)
-    substituteInPlace mcs/class/corlib/System/Environment.cs --replace /usr/share "$out/share"
+    substituteInPlace mcs/class/corlib/System/Environment.cs --replace-fail /usr/share "$out/share"
   '';
 
   # Fix mono DLLMap so it can find libX11 to run winforms apps
