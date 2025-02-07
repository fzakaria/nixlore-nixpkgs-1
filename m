From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-node-client: create binary in $out/bin
Date: Fri, 07 Feb 2025 23:55:52 +0000
Message-ID: <380234.patch.fac7ea109648@nixpkgs.nixlore.dev>
In-Reply-To: <380234@nixpkgs.nixlore.dev>
References: <380234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380234/commits/fac7ea109648fd991e705ecd1831983b11d43cc5
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
