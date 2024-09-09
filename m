From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] makeGaugePlugin: add autoPatchelfHook
Date: Mon, 09 Sep 2024 06:21:33 +0000
Message-ID: <340687.patch.a95d3696941d@nixpkgs.nixlore.dev>
In-Reply-To: <340687@nixpkgs.nixlore.dev>
References: <340687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340687/commits/a95d3696941dbc623f5f59d4e45d6bc93d408ee0
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ruby plugin is dynamically linked and requires patching.

(cherry picked from commit a691eb42d995b8a4f430837389f07a1993b623c7)
---
 pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
index 116effa45b14..81fbff823802 100644
--- a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
+++ b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
@@ -2,6 +2,7 @@
 , fetchzip
 , lib
 , writeScript
+, autoPatchelfHook
 }:
 
 { pname
@@ -33,6 +34,8 @@ stdenvNoCC.mkDerivation (finalAttrs: (lib.recursiveUpdate {
     stripRoot = false;
   };
 
+  nativeBuildInputs = [ autoPatchelfHook ];
+
   installPhase = ''
     mkdir -p "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
     cp -r . "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
