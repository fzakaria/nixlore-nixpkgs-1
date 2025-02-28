From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Install desktop entry for opening the web interface
Date: Fri, 28 Feb 2025 16:17:25 +0000
Message-ID: <385832.patch.8089ededa387@nixpkgs.nixlore.dev>
In-Reply-To: <385832@nixpkgs.nixlore.dev>
References: <385832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385832/commits/8089ededa38703896d66b06bf0749dc45cc14f44
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index b28e669f1bbd..f67c408a8f59 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -90,6 +90,8 @@ in
         install -Dm644 "$mf" "$mandir/$(basename "$mf")"
       done
 
+      install -Dm644 etc/linux-desktop/syncthing-ui.desktop $out/share/applications/syncthing-ui.desktop
+
     '' + lib.optionalString (stdenv.hostPlatform.isLinux) ''
       mkdir -p $out/lib/systemd/{system,user}
 
