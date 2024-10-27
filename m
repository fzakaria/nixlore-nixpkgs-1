From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.sqlite-lua: add nvimRequireCheck
Date: Sun, 27 Oct 2024 21:43:35 +0000
Message-ID: <351758.patch.20c46323e270@nixpkgs.nixlore.dev>
In-Reply-To: <351758@nixpkgs.nixlore.dev>
References: <351758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351758/commits/20c46323e270b5a67e56c111d6640456e8788e87
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a961274bd342..455454a058a8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2021,6 +2021,7 @@ in
     passthru = oa.passthru // {
       initLua = ''vim.g.sqlite_clib_path = "${sqlite.out}/lib/libsqlite3${stdenv.hostPlatform.extensions.sharedLibrary}"'';
     };
+    nvimRequireCheck = "sqlite";
   });
 
   ssr = super.ssr-nvim.overrideAttrs {
