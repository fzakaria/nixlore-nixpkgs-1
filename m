From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] departure-mono: use `sourceRoot`
Date: Mon, 16 Jun 2025 07:09:28 +0000
Message-ID: <417154.patch.23f472730beb@nixpkgs.nixlore.dev>
In-Reply-To: <417154@nixpkgs.nixlore.dev>
References: <417154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417154/commits/23f472730beb1e119a5bc6689c1da64e4bdeeaba
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up of https://github.com/NixOS/nixpkgs/pull/417058
---
 pkgs/by-name/de/departure-mono/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/departure-mono/package.nix b/pkgs/by-name/de/departure-mono/package.nix
index 84b4381e9f53..e3aefa976abc 100644
--- a/pkgs/by-name/de/departure-mono/package.nix
+++ b/pkgs/by-name/de/departure-mono/package.nix
@@ -14,12 +14,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-XYL76L266MKqClxfbPn/C6+x/vcs7AD56DtiDmQam2A=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/DepartureMono-${finalAttrs.version}";
+
   installPhase = ''
     runHook preInstall
 
-    install -D -m 444 DepartureMono-1.500/*.otf -t $out/share/fonts/otf
-    install -D -m 444 DepartureMono-1.500/*.woff -t $out/share/fonts/woff
-    install -D -m 444 DepartureMono-1.500/*.woff2 -t $out/share/fonts/woff2
+    install -D -m 444 *.otf -t $out/share/fonts/otf
+    install -D -m 444 *.woff -t $out/share/fonts/woff
+    install -D -m 444 *.woff2 -t $out/share/fonts/woff2
 
     runHook postInstall
   '';
