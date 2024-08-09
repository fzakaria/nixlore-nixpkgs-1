From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makeGaugePlugin: add autoPatchelfHook
Date: Fri, 09 Aug 2024 07:28:48 +0000
Message-ID: <333385.patch.a0fe84f26b0a@nixpkgs.nixlore.dev>
In-Reply-To: <333385@nixpkgs.nixlore.dev>
References: <333385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333385/commits/a0fe84f26b0a154e9191508f80b56b09b8041936
X-GitHub-Login: github-actions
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
