From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vrcx: Add flag `--ozone-platform-hint=auto` to avoid relaunch
Date: Sun, 27 Apr 2025 00:37:24 +0000
Message-ID: <402174.patch.f83e8fd2b122@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174/commits/f83e8fd2b122f297272583faefe2cccae3d9d853
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index 9d3d36e24c59..b18ec869d545 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -76,6 +76,7 @@ buildNpmPackage {
     cp -r ${backend} "$out/share/vrcx/resources/app.asar.unpacked/build/Electron"
 
     makeWrapper '${electron}/bin/electron' "$out/bin/vrcx"  \
+      --add-flags "--ozone-platform-hint=auto"              \
       --add-flags "$out/share/vrcx/resources/app.asar"      \
       --set NODE_ENV production                             \
       --set DOTNET_ROOT ${dotnet.runtime}/share/dotnet      \
