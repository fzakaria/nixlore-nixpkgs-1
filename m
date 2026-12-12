From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] hyprshell: install desktop entry
Date: Sat, 12 Dec 2026 17:28:27 +0000
Message-ID: <601434.patch.9fd5bc6ee93e@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/9fd5bc6ee93e915ee262dbef92e4b2f6b9423603
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/hy/hyprshell/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index 32f0e57d7494..f8053082ca08 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -34,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4-layer-shell
   ];
 
+  postInstall = ''
+    install -Dm644 packaging/hyprshell-settings.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/hyprshell-settings.desktop \
+      --replace-fail "Exec=/usr/bin/hyprshell" "Exec=hyprshell"
+    install -Dm644 packaging/hyprshell-settings.png -t $out/share/pixmaps
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix PATH : '${lib.makeBinPath [ gcc ]}'
