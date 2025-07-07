From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eudic: resolve inability to play pronunciation audio
Date: Mon, 07 Jul 2025 22:12:56 +0000
Message-ID: <423322.patch.419e511fc82f@nixpkgs.nixlore.dev>
In-Reply-To: <423322@nixpkgs.nixlore.dev>
References: <423322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423322/commits/419e511fc82fc7b09340b55563c75a2263e622ad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudic/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 7b7d59ad703b..e943552d3129 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -73,7 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp -r usr/share $out/share
     makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
-      --inherit-argv0
+      --inherit-argv0 \
+      --set GST_PLUGIN_PATH $out/share/eusoft-eudic/gstreamer-1.0
 
     runHook postInstall
   '';
