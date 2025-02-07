From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-node-client: create binary in $out/bin
Date: Fri, 07 Feb 2025 23:56:52 +0000
Message-ID: <380235.patch.503823388fe5@nixpkgs.nixlore.dev>
In-Reply-To: <380235@nixpkgs.nixlore.dev>
References: <380235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380235/commits/503823388fe5bd02b16912963b418f91b4f18b7d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recreate a link to the binary, the link was lost after https://github.com/NixOS/nixpkgs/pull/380018.
This fixes the build of the neovim wrapper.
---
 pkgs/by-name/ne/neovim-node-client/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
index d4113c263141..5fe372124b4c 100644
--- a/pkgs/by-name/ne/neovim-node-client/package.nix
+++ b/pkgs/by-name/ne/neovim-node-client/package.nix
@@ -27,6 +27,11 @@ buildNpmPackage rec {
     runHook postBuild
   '';
 
+  postInstall = ''
+    mkdir $out/bin
+    ln -s $out/lib/node_modules/neovim/node_modules/.bin/neovim-node-host $out/bin/neovim-node-host
+  '';
+
   meta = {
     mainProgram = "neovim-node-host";
     description = "Nvim msgpack API client and remote plugin provider";
