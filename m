From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: fix desktop file
Date: Wed, 26 Feb 2025 21:34:07 +0000
Message-ID: <385395.patch.569dd9444f12@nixpkgs.nixlore.dev>
In-Reply-To: <385395@nixpkgs.nixlore.dev>
References: <385395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385395/commits/569dd9444f124b49a256b436e6ab0facdda52d25
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubemx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index 66b1f8a3f8c5..e5ee00a4e080 100644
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
