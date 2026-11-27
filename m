From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:04 +0000
Message-ID: <594068.patch.851cd3aeb34e@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/851cd3aeb34efa970fa6aff9d03f0164cfebc540
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/utils/build-vim-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index 40b4b88fd6b7..c16987e733e9 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -23,7 +23,7 @@
       ...
     }@attrs:
     let
-      pos = builtins.unsafeGetAttrPos "src" attrs;
+      pos = attrs.pos or builtins.unsafeGetAttrPos "src" attrs;
       drv = stdenv.mkDerivation (
         attrs
         // {
