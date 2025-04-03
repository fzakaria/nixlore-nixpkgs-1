From: "Kristen Couty" <kristen.couty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badlion-client: add missing libxshmfence in appimage
Date: Thu, 03 Apr 2025 15:19:02 +0000
Message-ID: <395784.patch.67c1dfe101d3@nixpkgs.nixlore.dev>
In-Reply-To: <395784@nixpkgs.nixlore.dev>
References: <395784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395784/commits/67c1dfe101d3b82b4cfef4bdc565bcb354ee9f98
X-GitHub-Login: pixilie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badlion-client/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
index 557dfbdb4c84..3e396e038557 100644
--- a/pkgs/by-name/ba/badlion-client/package.nix
+++ b/pkgs/by-name/ba/badlion-client/package.nix
@@ -20,6 +20,8 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];
+
   extraInstallCommands = ''
     install -Dm444 ${appimageContents}/BadlionClient.desktop $out/share/applications/BadlionClient.desktop
     install -Dm444 ${appimageContents}/BadlionClient.png $out/share/pixmaps/BadlionClient.png
