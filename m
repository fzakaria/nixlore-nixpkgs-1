From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpris-timer: install binary under correct name
Date: Sun, 08 Dec 2024 03:37:06 +0000
Message-ID: <363042.patch.71fb526a35c2@nixpkgs.nixlore.dev>
In-Reply-To: <363042@nixpkgs.nixlore.dev>
References: <363042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363042/commits/71fb526a35c2a30263f1cc8eec8123e732300f0b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpris-timer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index 2e1ad0532330..2b1af2994b70 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -50,6 +50,8 @@ buildGoModule rec {
   ];
 
   postInstall = ''
+    mv $out/bin/cmd $out/bin/mpris-timer
+
     install -Dm644 internal/ui/res/icon.svg $out/share/icons/hicolor/scalable/apps/io.github.efogdev.mpris-timer.svg
     install -Dm644 misc/io.github.efogdev.mpris-timer.desktop -t $out/share/applications
     install -Dm644 misc/io.github.efogdev.mpris-timer.metainfo.xml -t $out/share/metainfo
