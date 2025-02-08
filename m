From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciscoPacketTracer8: fix build with noBrokenSymlinks
Date: Sat, 08 Feb 2025 10:24:43 +0000
Message-ID: <380309.patch.ed1ddbac51be@nixpkgs.nixlore.dev>
In-Reply-To: <380309@nixpkgs.nixlore.dev>
References: <380309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380309/commits/ed1ddbac51be75943275819c7df8141f3da7b810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 4f0801c984b5..f07f943cbf20 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -136,7 +136,6 @@ stdenvNoCC.mkDerivation {
 
     mkdir -p $out/bin
     ln -s ${fhs-env}/bin/${fhs-env.name} $out/bin/packettracer8
-    ln -s ${fhs-env}/usr $out/usr
 
     runHook postInstall
   '';
