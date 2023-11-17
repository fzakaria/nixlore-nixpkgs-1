From: "lizelive" <github@lize.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: fix blender wrapper mainProgram
Date: Fri, 17 Nov 2023 02:09:07 +0000
Message-ID: <268003.patch.d559c06f39e1@nixpkgs.nixlore.dev>
In-Reply-To: <268003@nixpkgs.nixlore.dev>
References: <268003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268003/commits/d559c06f39e1b897e8134a8748d516362389b595
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
index 7450827a8fa9..69eb37515f70 100644
--- a/pkgs/applications/misc/blender/wrapper.nix
+++ b/pkgs/applications/misc/blender/wrapper.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = blender.pname + "-wrapped";
   src = blender;
 
-  inherit (blender) version meta;
+  inherit (blender) version;
+  meta = blender.meta // { mainProgram = pname; };
 
   nativeBuildInputs = [ blender.pythonPackages.wrapPython makeWrapper ];
   installPhase = ''
