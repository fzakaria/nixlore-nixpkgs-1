From: =?utf-8?q?Tracteur_Blind=C3=A9?= <tracteur@chiral.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: Add installPhase hooks
Date: Fri, 17 May 2024 02:46:12 +0000
Message-ID: <312337.patch.465257bcb2da@nixpkgs.nixlore.dev>
In-Reply-To: <312337@nixpkgs.nixlore.dev>
References: <312337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312337/commits/465257bcb2daec5e8dccda1c78b099d12f3b1fda
X-GitHub-Login: tracteurblinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/4/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index b0db2e0b4f4f..111cf9e0a187 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -132,6 +132,8 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "man" ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/bin"
     cp bin/godot.* $out/bin/godot4
 
@@ -144,6 +146,8 @@ stdenv.mkDerivation rec {
       --replace "Godot Engine" "Godot Engine 4"
     cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
     cp icon.png "$out/share/icons/godot.png"
+
+    runHook postInstall
   '';
 
   meta = {
