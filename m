From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimspector: added vimspector_process_list
Date: Thu, 27 Jun 2024 17:15:31 +0000
Message-ID: <322969.patch.48be2676235d@nixpkgs.nixlore.dev>
In-Reply-To: <322969@nixpkgs.nixlore.dev>
References: <322969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322969/commits/48be2676235dcdba5a2fdd2fc2b2f124372c10d4
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix         | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1eb32501131a..b87225a2a58b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1934,6 +1934,26 @@
     };
   };
 
+  vimspector = super.vimspector.overrideAttrs (old:
+  let vimspector_process_list = buildGoModule
+    {
+      pname = "vimspector_process_list";
+      version = old.version;
+      vendorHash = "sha256-uBxWR8gAJHsRYniDC/e013LJlA2RSaWYkVw/7reWrZs=";
+      preBuild = ''
+        ln -s $(pwd)/vendor $(pwd)/support/vimspector_process_list/
+        cd support/vimspector_process_list
+      '';
+      src = old.src;
+    };
+  in
+  {
+    postInstall = ''
+      # adding simple process picker - https://github.com/puremourning/vimspector/blob/ee3bd0120525978521168eda1c3a64ef24e3cb86/support/vimspector_process_list/README.md
+      ln -s ${vimspector_process_list}/bin/vimspector_process_list $out/support/vimspector_process_list/
+    '';
+  });
+
   vimproc-vim = super.vimproc-vim.overrideAttrs {
     buildInputs = [ which ];
 
