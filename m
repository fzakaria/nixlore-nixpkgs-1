From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] antora: declare passthru.updateScript
Date: Sun, 04 Aug 2024 22:01:30 +0000
Message-ID: <332341.patch.8d93801da996@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/8d93801da996336296d382433c9c9edfddb7061b
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index db7bfc78dfeb..23320e04cdd3 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -2,6 +2,7 @@
   buildNpmPackage,
   fetchFromGitLab,
   lib,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -28,6 +29,8 @@ buildNpmPackage rec {
     ln -s $out/lib/node_modules/antora-build/packages/cli/bin/antora $out/bin/antora
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Modular documentation site generator. Designed for users of Asciidoctor";
     homepage = "https://antora.org";
