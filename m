From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kohighlights: dont install docs/screens
Date: Sat, 24 May 2025 02:43:15 +0000
Message-ID: <410382.patch.1adb5b4187bf@nixpkgs.nixlore.dev>
In-Reply-To: <410382@nixpkgs.nixlore.dev>
References: <410382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410382/commits/1adb5b4187bf55cb5c1f1ec076192af647b21c20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5e4bc3d068ca0dc18deb96c3e6dc4c4ecd8c7d0)
---
 pkgs/by-name/ko/kohighlights/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
index 5f5a244319fb..d121c6d3119b 100644
--- a/pkgs/by-name/ko/kohighlights/package.nix
+++ b/pkgs/by-name/ko/kohighlights/package.nix
@@ -61,6 +61,7 @@ python3Packages.buildPythonApplication rec {
     runHook preInstall
 
     mkdir -p $out/bin $out/share/KoHighlights
+    rm -rf docs screens
     cp -r * $out/share/KoHighlights
     makeWrapper ${python3.interpreter} $out/bin/KoHighlights \
       --add-flags "$out/share/KoHighlights/main.py" \
