From: "Boroczki, Lajos" <boroczki.lajos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add SessionSockdirGroup=xrdp to sesman config
Date: Sun, 29 Sep 2024 17:32:12 +0000
Message-ID: <345334.patch.2f5a9ad9b430@nixpkgs.nixlore.dev>
In-Reply-To: <345334@nixpkgs.nixlore.dev>
References: <345334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345334/commits/2f5a9ad9b43021d1baf31d3f9d0a38d7297ffcbb
X-GitHub-Login: blajos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/xrdp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index d1882e3ddd13..191a09c422cf 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -130,6 +130,7 @@ let
       cp $src/keygen/openssl.conf $out/share/xrdp/openssl.conf
 
       substituteInPlace $out/etc/xrdp/sesman.ini --replace /etc/xrdp/pulse $out/etc/xrdp/pulse
+      substituteInPlace $out/etc/xrdp/sesman.ini --replace '#SessionSockdirGroup=root' 'SessionSockdirGroup=xrdp'
 
       # remove all session types except Xorg (they are not supported by this setup)
       perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini
