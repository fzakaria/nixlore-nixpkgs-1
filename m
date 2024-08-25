From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: subtitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 14:48:25 +0000
Message-ID: <337260.patch.a7f7a1b43de5@nixpkgs.nixlore.dev>
In-Reply-To: <337260@nixpkgs.nixlore.dev>
References: <337260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337260/commits/a7f7a1b43de532b53476f5aaac3c5c771538aba5
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 31a96a5d8422..f4dd2f54bd07 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -18,7 +18,7 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     install -Dm444 ${appimageContents}/alvr.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/alvr.desktop \
-      --replace 'Exec=alvr_dashboard' 'Exec=alvr'
+      --replace-fail 'Exec=alvr_dashboard' 'Exec=alvr'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
