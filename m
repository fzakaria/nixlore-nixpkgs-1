From: "PickaxeHit" <95094338+PickaxeHit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: fix missing icon
Date: Thu, 27 Feb 2025 05:57:43 +0000
Message-ID: <385477.patch.433fc77b129b@nixpkgs.nixlore.dev>
In-Reply-To: <385477@nixpkgs.nixlore.dev>
References: <385477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385477/commits/433fc77b129b289626bba508b3570b50d4748fec
X-GitHub-Login: PickaxeHit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubemx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index e5ee00a4e080..6c03707bb5dc 100644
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
