From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sqlite-lua: fix postPatch
Date: Mon, 21 Oct 2024 21:52:14 +0000
Message-ID: <350354.patch.5aa28794e768@nixpkgs.nixlore.dev>
In-Reply-To: <350354@nixpkgs.nixlore.dev>
References: <350354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350354/commits/5aa28794e768299f2896e0d6aa6cc27e5621f096
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d977d0ac9df1..517f8d1f9216 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2003,7 +2003,7 @@ in
       in
       ''
         substituteInPlace lua/sqlite/defs.lua \
-          --replace "path = vim.g.sqlite_clib_path" "path = vim.g.sqlite_clib_path or ${lib.escapeShellArg libsqlite}"
+          --replace-warn "path = vim.g.sqlite_clib_path" "path = vim.g.sqlite_clib_path or '${libsqlite}'"
       '';
 
     passthru = oa.passthru // {
