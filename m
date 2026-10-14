From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/41] satty: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:46 +0000
Message-ID: <574150.patch.e5d24b52ff5f@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/e5d24b52ff5fd38ee98685d58d89aaa9cccd01d2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/sa/satty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
index 3d9b5bf7e359..b436b950f6e5 100644
--- a/pkgs/by-name/sa/satty/package.nix
+++ b/pkgs/by-name/sa/satty/package.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -Dt $out/share/icons/hicolor/scalable/apps/ assets/satty.svg
+    install -Dm644 org.satty.Satty.metainfo.xml -t $out/share/metainfo
 
     installShellCompletion --cmd satty \
       --bash completions/satty.bash \
