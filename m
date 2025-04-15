From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-with-extensions: fix GDB behaviour
Date: Tue, 15 Apr 2025 20:17:29 +0000
Message-ID: <398970.patch.0a1f103582e3@nixpkgs.nixlore.dev>
In-Reply-To: <398970@nixpkgs.nixlore.dev>
References: <398970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398970/commits/0a1f103582e3c1177ebd477ebb45e91d095c3c5f
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GDB started by Ghidra tries to import files from
${out}/lib which we didn't provide in the wrapped
Ghidra.

Closes #393241
---
 pkgs/tools/security/ghidra/with-extensions.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/ghidra/with-extensions.nix b/pkgs/tools/security/ghidra/with-extensions.nix
index e1ddfed4a06a..ff62e7f25804 100644
--- a/pkgs/tools/security/ghidra/with-extensions.nix
+++ b/pkgs/tools/security/ghidra/with-extensions.nix
@@ -35,6 +35,11 @@ let
           makeWrapper '${ghidra}/bin/ghidra-analyzeHeadless' "$out/bin/ghidra-analyzeHeadless" \
             --set NIX_GHIDRAHOME "$out/lib/ghidra/Ghidra"
           ln -s ${ghidra}/share $out/share
+          mkdir -p $out/lib/ghidra/Ghidra
+          shopt -s extglob
+          ln -s ${ghidra}/lib/ghidra/Ghidra/!(Extensions) $out/lib/ghidra/Ghidra/
+          shopt -u extglob
+          ln -s ${ghidra}/lib/ghidra/Ghidra/Extensions/* $out/lib/ghidra/Ghidra/Extensions
         ''
         + lib.optionalString stdenv.hostPlatform.isDarwin ''
           convertDesktopFiles $prefix
