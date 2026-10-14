From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/41] frame-media-converter: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:24 +0000
Message-ID: <574150.patch.e59c65308a70@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/e59c65308a705f9ab31ad4b90229d5ce1a0f89c4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fr/frame-media-converter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
index 634fac621ba7..01b4321f9b37 100644
--- a/pkgs/by-name/fr/frame-media-converter/package.nix
+++ b/pkgs/by-name/fr/frame-media-converter/package.nix
@@ -78,6 +78,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install -Dm444 "frame-app/resources/app-icons/$file" \
         "$out/share/icons/hicolor/''${size}x''${size}/apps/frame.png"
     done
+
+    install -Dm644 packaging/flathub/io.github._66HEX.Frame.metainfo.xml -t $out/share/metainfo
   '';
 
   postFixup = ''
