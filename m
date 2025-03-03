From: "PickaxeHit" <95094338+PickaxeHit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: fix missing icon
Date: Mon, 03 Mar 2025 16:19:05 +0000
Message-ID: <386772.patch.619ca80c9431@nixpkgs.nixlore.dev>
In-Reply-To: <386772@nixpkgs.nixlore.dev>
References: <386772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386772/commits/619ca80c9431395f4c09bc3d4f36960b26f847d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63045b429f1b6320546c4f2d1dc15800ad5edcf2)
---
 pkgs/by-name/st/stm32cubemx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index f826d7498bc6..aaac9a7fe3eb 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -97,8 +97,9 @@ buildFHSEnv {
   inherit (package) pname version meta;
   runScript = "${package.outPath}/bin/stm32cubemx";
   extraInstallCommands = ''
-    mkdir -p $out/share/applications
+    mkdir -p $out/share/{applications,icons}
     ln -sf ${package.outPath}/share/applications/* $out/share/applications/
+    ln -sf ${package.outPath}/share/icons/* $out/share/icons/
   '';
   targetPkgs =
     pkgs: with pkgs; [
