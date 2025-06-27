From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openmodelica: Enable parallel building
Date: Fri, 27 Jun 2025 02:05:58 +0000
Message-ID: <420403.patch.cd6592ae96ac@nixpkgs.nixlore.dev>
In-Reply-To: <420403@nixpkgs.nixlore.dev>
References: <420403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420403/commits/cd6592ae96ac31407aea674c8a15907769077df2
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmodelica/mkderivation/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
index 65bb706e2d02..b08fc6ba3e3a 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
@@ -138,6 +138,8 @@ stdenv.mkDerivation (
 
     dontUseCmakeConfigure = true;
 
+    enableParallelBuilding = true;
+
     hardeningDisable = [ "format" ];
   }
 )
