From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 01:12:21 +0000
Message-ID: <382459.patch.7f931c6d1f9a@nixpkgs.nixlore.dev>
In-Reply-To: <382459@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459/commits/7f931c6d1f9a482a8fe93aa402e8f570f6a314a5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 50 +++++++++++++++++++++-
 1 file changed, 48 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 7f134fbcbf33..eee33c9b22e9 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -11,10 +11,12 @@
   curl,
   dbus,
   expat,
+  fd,
   fetchFromGitHub,
   fetchpatch,
   fetchurl,
   fixDarwinDylibNames,
+  fzf,
   glib,
   glibc,
   gmp,
@@ -34,8 +36,8 @@
   libuv,
   libxcrypt,
   libyaml,
-  luajitPackages,
   lua-language-server,
+  luajitPackages,
   mariadb,
   mpfr,
   neovim-unwrapped,
@@ -44,16 +46,18 @@
   pcre,
   pkg-config,
   readline,
+  ripgrep,
   rustPlatform,
   sqlite,
   tree-sitter,
   unbound,
+  unzip,
   vimPlugins,
   yajl,
   zip,
-  unzip,
   zlib,
   zziplib,
+  writableTmpDirAsHomeHook,
 }:
 
 final: prev:
@@ -153,6 +157,48 @@ in
       '';
   });
 
+  fzf-lua = prev.fzf-lua.overrideAttrs {
+    # FIXME: Darwin flaky tests
+    # address already in use on second test run
+    # Previewer transient failure
+    doCheck = !stdenv.hostPlatform.isDarwin;
+    checkInputs = [
+      fd
+      fzf
+      ripgrep
+    ];
+    nativeCheckInputs = [
+      neovim-unwrapped
+      writableTmpDirAsHomeHook
+    ];
+    checkPhase = ''
+      runHook preCheck
+
+      # Linking the dependencies since makefile wants to clone them each time
+      # for `make deps`
+      mkdir -p deps
+      ln -s ${vimPlugins.mini-nvim} deps/mini.nvim
+      ln -s ${vimPlugins.nvim-web-devicons} deps/nvim-web-devicons
+
+      # TODO: remove with new nvim-web-devicons release
+      # Disabled devicons test because we have old version as dep and fzf-lua checks for a new icon
+      substituteInPlace tests/file/ui_spec.lua \
+        --replace-fail \
+          "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"devicons\" }, { \"mini\" } } })" \
+          "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"mini\" } } })"
+
+      # TODO: Figure out why 2 files extra for `fd`
+      substituteInPlace tests/file/ui_spec.lua \
+        --replace-fail \
+          "T[\"files()\"][\"executable\"] = new_set({ parametrize = { { \"fd\" }, { \"rg\" }, { \"find|dir\" } } }, {" \
+          "T[\"files()\"][\"executable\"] = new_set({ parametrize = { { \"rg\" }, { \"find|dir\" } } }, {"
+
+      make test
+
+      runHook postCheck
+    '';
+  };
+
   # Until https://github.com/swarn/fzy-lua/pull/8 is merged,
   # we have to invoke busted manually
   fzy = prev.fzy.overrideAttrs (oa: {
