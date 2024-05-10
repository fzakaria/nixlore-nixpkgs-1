From: "caeklol" <me@caek.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ide: Fix .desktop file
Date: Fri, 10 May 2024 17:00:53 +0000
Message-ID: <310643.patch.5c8f30b56ec3@nixpkgs.nixlore.dev>
In-Reply-To: <310643@nixpkgs.nixlore.dev>
References: <310643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310643/commits/5c8f30b56ec3d0ee7e0328b2fb5396c37e700d84
X-GitHub-Login: abunchofdroppedapples
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 68e873fc2865..7184705a178a 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -20,6 +20,7 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
     install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
+    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
   '';
 
   extraPkgs = pkgs: with pkgs; [ libsecret ];
