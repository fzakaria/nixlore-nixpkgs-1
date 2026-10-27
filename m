From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/42] neovim-unwrapped: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:48 +0000
Message-ID: <579597.patch.374bc5a8f17c@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/374bc5a8f17c4f5e4bbf930e12a0c13865a6fa80
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091948.nUiCeAMGihVXUgImunPMoWETJKAgHyXyBPcXSKjHttU@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 7129b9c375e2..4bc993685954 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -258,6 +258,10 @@ stdenv.mkDerivation (
       '') finalAttrs.treesitter-parsers
     );
 
+    postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ../runtime/nvim.appdata.xml $out/share/metainfo/io.neovim.nvim.metainfo.xml
+    '';
+
     shellHook = ''
       export VIMRUNTIME=$PWD/runtime
     '';
