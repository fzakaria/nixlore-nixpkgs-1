From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-fhs: init
Date: Mon, 12 Aug 2024 02:12:04 +0000
Message-ID: <334032.patch.5cb089de9543@nixpkgs.nixlore.dev>
In-Reply-To: <334032@nixpkgs.nixlore.dev>
References: <334032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334032/commits/5cb089de95432ce589a976afdcbbb2c2586053d2
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue: https://github.com/NixOS/nixpkgs/issues/281219
---
 pkgs/by-name/ne/neovim-fhs/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/ne/neovim-fhs/package.nix

diff --git a/pkgs/by-name/ne/neovim-fhs/package.nix b/pkgs/by-name/ne/neovim-fhs/package.nix
new file mode 100644
index 000000000000..85852bbe1d89
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-fhs/package.nix
@@ -0,0 +1,13 @@
+{
+  buildFHSEnv,
+  writeShellScript,
+  neovim,
+}:
+buildFHSEnv {
+  name = "nvim-fhs";
+  targetPkgs = pkgs: [ neovim ];
+
+  runScript = writeShellScript "nvim-fhs.sh" ''
+    exec ${neovim}/bin/nvim "$@"
+  '';
+}
