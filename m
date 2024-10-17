From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gshogi: fix double wrapping
Date: Thu, 17 Oct 2024 23:27:54 +0000
Message-ID: <349425.patch.79d29ca79e06@nixpkgs.nixlore.dev>
In-Reply-To: <349425@nixpkgs.nixlore.dev>
References: <349425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349425/commits/79d29ca79e068aa4cebd148aa03814ca84a23735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gshogi/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/gshogi/default.nix b/pkgs/games/gshogi/default.nix
index a4e9b903dc1c..cd678f5712bf 100644
--- a/pkgs/games/gshogi/default.nix
+++ b/pkgs/games/gshogi/default.nix
@@ -30,6 +30,12 @@ python3.pkgs.buildPythonApplication rec {
     pycairo
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   meta = with lib; {
     homepage = "http://johncheetham.com/projects/gshogi/";
     description = "A graphical implementation of the Shogi board game, also known as Japanese Chess";
