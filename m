From: =?utf-8?q?Guillaume_Cl=C3=A9roux?= <73357644+gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprine-bin: add wayland support
Date: Mon, 29 Jul 2024 17:58:35 +0000
Message-ID: <330909.patch.1d8c6d19334c@nixpkgs.nixlore.dev>
In-Reply-To: <330909@nixpkgs.nixlore.dev>
References: <330909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330909/commits/1d8c6d19334c0e59f6fc15de4d1e597945de463b
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding wayland support with makeWrapper for appImage build
---
 .../instant-messengers/caprine-bin/build-from-appimage.nix   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
index ed0e978c1524..31e7abd62dee 100644
--- a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
+++ b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
@@ -4,6 +4,7 @@
 , pname
 , version
 , sha256
+, makeWrapper
 , metaCommon ? { }
 }:
 
@@ -27,6 +28,10 @@ in
   '';
 
   extraInstallCommands = ''
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram $out/bin/caprine \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+
     mkdir -p $out/share
     "${xorg.lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
     ln -s ${extracted}/caprine.png $out/share/icons/caprine.png
