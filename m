From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.blink-pairs: init at 0.2.0
Date: Tue, 18 Mar 2025 22:48:04 +0000
Message-ID: <391102.patch.42cea0791ee6@nixpkgs.nixlore.dev>
In-Reply-To: <391102@nixpkgs.nixlore.dev>
References: <391102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391102/commits/42cea0791ee6fa504d1c7955c4ebdea8e8e86b0c
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/blink-pairs/default.nix     | 61 +++++++++++++++++++
 .../editors/vim/plugins/overrides.nix         |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
new file mode 100644
index 000000000000..d469e1ee8dbd
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  vimUtils,
+  stdenv,
+  nix-update-script,
+}:
+let
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Saghen";
+    repo = "blink.pairs";
+    tag = "v${version}";
+    hash = "sha256-fOOo+UnrbQJFWyqjpiFwhytlPoPRnUlGswQdZb3/ws0=";
+  };
+
+  blink-pairs-lib = rustPlatform.buildRustPackage {
+    pname = "blink-pairs";
+    inherit version src;
+
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-vkybRuym1yibaw943Gs9luYLdYEp4tgvA8e4maATiTY=";
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "blink.pairs";
+  inherit version src;
+
+  preInstall =
+    let
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      mkdir -p target/release
+      ln -s ${blink-pairs-lib}/lib/libblink_pairs${ext} target/release/
+    '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "vimPlugins.blink-pairs.blink-pairs-lib";
+    };
+
+    # needed for the update script
+    inherit blink-pairs-lib;
+  };
+
+  meta = {
+    description = "Rainbow highlighting and intelligent auto-pairs for Neovim";
+    homepage = "https://github.com/Saghen/blink.pairs";
+    changelog = "https://github.com/Saghen/blink.pairs/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ isabelroses ];
+  };
+}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a78d1b5c4699..c81e450df2e7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -308,6 +308,8 @@ in
     dependencies = [ self.plenary-nvim ];
   };
 
+  blink-pairs = callPackage ./non-generated/blink-pairs { };
+
   bluloco-nvim = super.bluloco-nvim.overrideAttrs {
     dependencies = [ self.lush-nvim ];
   };
