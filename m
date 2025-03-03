From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: fix desktop file
Date: Mon, 03 Mar 2025 16:12:04 +0000
Message-ID: <386770.patch.ce6481439dc1@nixpkgs.nixlore.dev>
In-Reply-To: <386770@nixpkgs.nixlore.dev>
References: <386770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386770/commits/ce6481439dc1ceb0d78d0e56f1ae5f5665560e4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cba67f654e0ee8cce545e365d4322e78ed314faf)
---
 pkgs/by-name/st/stm32cubemx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index e5817a5f2faa..f826d7498bc6 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -96,6 +96,10 @@ in
 buildFHSEnv {
   inherit (package) pname version meta;
   runScript = "${package.outPath}/bin/stm32cubemx";
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    ln -sf ${package.outPath}/share/applications/* $out/share/applications/
+  '';
   targetPkgs =
     pkgs: with pkgs; [
       alsa-lib
