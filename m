From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/88] listen1: fix build
Date: Tue, 23 Jan 2024 14:04:35 +0000
Message-ID: <283222.patch.8ac78a35ff33@nixpkgs.nixlore.dev>
In-Reply-To: <283222@nixpkgs.nixlore.dev>
References: <283222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283222/commits/8ac78a35ff3329098a59c41b3db43f5329a5cf3f
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listen1/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
index c240c56f6fdf..532b4360ed6e 100644
--- a/pkgs/by-name/li/listen1/package.nix
+++ b/pkgs/by-name/li/listen1/package.nix
@@ -13,7 +13,6 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    mv $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/listen1.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/listen1.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
