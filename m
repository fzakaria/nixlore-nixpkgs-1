From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] init neovim plugin updater
Date: Wed, 18 Sep 2024 21:24:04 +0000
Message-ID: <342884.patch.479954a9aa8a@nixpkgs.nixlore.dev>
In-Reply-To: <342884@nixpkgs.nixlore.dev>
References: <342884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342884/commits/479954a9aa8aacdf497e5e5090486c96b603a771
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wip

wip
---
 .../vim/plugins/neovim-luarocks-plugins.csv   |  4 ++
 .../ne/neovim-plugins-updater/package.nix     | 52 +++++++++++++++++++
 .../ne/neovim-plugins-updater/update.py       | 23 ++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
 create mode 100644 pkgs/by-name/ne/neovim-plugins-updater/package.nix
 create mode 100644 pkgs/by-name/ne/neovim-plugins-updater/update.py

diff --git a/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv b/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
new file mode 100644
index 000000000000..ce3083ff41cd
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
@@ -0,0 +1,4 @@
+name,rockspec,ref,server,version,luaversion,maintainers
+gitsigns.nvim,https://raw.githubusercontent.com/lewis6991/gitsigns.nvim/main/gitsigns.nvim-scm-1.rockspec,,,,5.1,
+haskell-tools.nvim,,,,,,mrcjkb
+
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/package.nix b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
new file mode 100644
index 000000000000..c6a1373338cd
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
@@ -0,0 +1,52 @@
+{ nix
+, makeWrapper
+, python3Packages
+, lib
+, luarocks-package-updater
+# , nix-prefetch-git
+, nix-prefetch-scripts
+# , luarocks-nix
+, lua5_1
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "neovim-plugins-updater";
+  version = "0.1";
+
+  format = "other";
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+    python3Packages.wrapPython
+  ];
+  propagatedBuildInputs = [
+    python3Packages.gitpython
+    (python3Packages.toPythonModule luarocks-package-updater)
+  ];
+
+  dontUnpack = true;
+
+  #      --prefix PATH : "${path}"
+  postFixup = ''
+    echo "pluginupdate folder ${pluginupdate}"
+    wrapProgram $out/bin/neovim-plugins-updater \
+     --prefix PYTHONPATH : "${pluginupdate}"
+  '';
+
+  # installPhase =
+  #   ''
+  #   mkdir -p $out/bin
+  #   cp ${./update.py} $out/bin/neovim-plugins-updater
+  #
+  #   wrapPythonProgramsIn "$out"
+  # '';
+    # # wrap python scripts
+    # makeWrapperArgs+=( --prefix PATH : "${path}" --prefix PYTHONPATH : "$out/lib" )
+    # wrapPythonProgramsIn "$out"
+  shellHook = ''
+    export PYTHONPATH="maintainers/scripts/pluginupdate-py:$PYTHONPATH"
+  '';
+
+  meta.mainProgram = "luarocks-packages-updater";
+}
+
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/update.py b/pkgs/by-name/ne/neovim-plugins-updater/update.py
new file mode 100644
index 000000000000..f875544c278c
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-plugins-updater/update.py
@@ -0,0 +1,23 @@
+
+
+import updater
+
+INPUT_FILENAME = "pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv"
+# PKG_LIST = "maintainers/scripts/luarocks-packages.csv"
+
+def main():
+    # editor = LuaEditor(
+    #     "lua",
+    #     ROOT,
+    #     "",
+    #     default_in=INPUT_FILENAME,
+    #     default_out=GENERATED_NIXFILE,
+    # )
+    #
+    # editor.run()
+
+    print("ttoto")
+
+if __name__ == "__main__":
+    main()
+
