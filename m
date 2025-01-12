From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: don't litter /
Date: Sun, 12 Jan 2025 23:22:28 +0000
Message-ID: <373314.patch.4e89837f4e47@nixpkgs.nixlore.dev>
In-Reply-To: <373314@nixpkgs.nixlore.dev>
References: <373314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373314/commits/4e89837f4e475db75b1cd54cefb0fc2ce4be6f52
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves the output files from $out/ to $out/share/alacritty-theme/
Without this, ~/.nix-profile/ is filled with alacritty-theme files
when using alacritty-theme from home-manager.
---
 pkgs/by-name/al/alacritty-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index a5e7d6f44c0c..27a953458bf0 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (self: {
   sourceRoot = "${self.src.name}/themes";
   installPhase = ''
     runHook preInstall
-    install -Dt $out *.toml
+    install -Dt $out/share/alacritty-theme *.toml
     runHook postInstall
   '';
 
