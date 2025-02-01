From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.color: modernized derivation - Added longDescription and changelog field - Removed with lib;
Date: Sat, 01 Feb 2025 14:05:28 +0000
Message-ID: <378550.patch.1d6fc3e0b79b@nixpkgs.nixlore.dev>
In-Reply-To: <378550@nixpkgs.nixlore.dev>
References: <378550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378550/commits/1d6fc3e0b79b25c19cec639b12f6c7977cd6191d
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/color/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
index dee46cedade1..49b5e13988de 100644
--- a/pkgs/development/ocaml-modules/color/default.nix
+++ b/pkgs/development/ocaml-modules/color/default.nix
@@ -22,10 +22,14 @@ buildDunePackage rec {
     gg
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Converts between different color formats";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fgaz ];
+    longDescription = ''
+      Library that converts between different color formats. Right now it deals with RGB[A], HSL[A], OkLab, and Oklch formats. All those format convert to and from [Gg.Color.t]
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
     homepage = "https://github.com/anuragsoni/color";
+    changelog = "https://github.com/anuragsoni/color/blob/${version}/CHANGES.md";
   };
 }
