From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Thu, 01 May 2025 20:20:10 +0000
Message-ID: <403252.c2845685267@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2845685267
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I've made some progress on this; it's a little ugly, but we can patch how the plugin runs its `cmd`.

This probably isn't the correct approach, but it's hard to avoid patching when the plugin is hard-coded to run it's exe via deno in a very specific way 😕

Diff
```diff
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 72db22346c62..8a87296b70e8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -9,6 +9,7 @@
   fetchpatch,
   fetchurl,
   neovimUtils,
+  wrapNeovimUnstable,
   replaceVars,
   symlinkJoin,
   # Language dependencies
@@ -2744,17 +2745,28 @@ in
     ];
   };
 
-  peek-nvim = super.peek-nvim.overrideAttrs {
-    nativeBuildInputs = [ deno ];
+  peek-nvim = super.peek-nvim.overrideAttrs (old: {
 
-    buildPhase = ''
-      runHook preBuild
-
-      deno task --quiet build:fast
+    # Patch peek-nvim to run using nixpkgs deno
+    # This means end-users have to build peek-nvim the first time they use it...
+    patches = [
+      (replaceVars ./patches/peek-nvim/cmd.patch {
+        DENO = lib.getExe deno;
+      })
+    ];
 
-      runHook postBuild
-    '';
-  };
+    passthru = old.passthru // {
+      example = wrapNeovimUnstable neovim-unwrapped {
+        plugins = [ self.peek-nvim ];
+        luaRcContent = ''
+          require("peek").setup({})
+          vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
+          vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
+        '';
+        # wrapperArgs = "--prefix PATH : ${lib.makeBinPath [ deno ]}";
+      };
+    };
+  });
 
   persisted-nvim = super.persisted-nvim.overrideAttrs {
     nvimSkipModules = [
diff --git a/pkgs/applications/editors/vim/plugins/patches/peek-nvim/cmd.patch b/pkgs/applications/editors/vim/plugins/patches/peek-nvim/cmd.patch
new file mode 100644
index 000000000000..1fd0a6c39b0b
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/patches/peek-nvim/cmd.patch
@@ -0,0 +1,38 @@
+diff --git a/app/src/main.ts b/app/src/main.ts
+index c82d914..e8542f3 100644
+--- a/app/src/main.ts
++++ b/app/src/main.ts
+@@ -73,7 +73,7 @@ async function init(socket: WebSocket) {
+     const onListen: Deno.ServeOptions['onListen'] = ({ hostname, port }) => {
+       const serverUrl = `${hostname.replace('0.0.0.0', 'localhost')}:${port}`;
+       logger.info(`listening on ${serverUrl}`);
+-      const webview = new Deno.Command('deno', {
++      const webview = new Deno.Command('@DENO@', {
+         cwd: dirname(fromFileUrl(Deno.mainModule)),
+         args: [
+           'run',
+diff --git a/lua/peek/app.lua b/lua/peek/app.lua
+index af5148e..5e67563 100644
+--- a/lua/peek/app.lua
++++ b/lua/peek/app.lua
+@@ -38,10 +38,17 @@ function module.setup()
+   end
+ 
+   cmd = vim.list_extend({
+-    'deno',
+-    'task',
+-    '--quiet',
++    '@DENO@',
+     'run',
++    '--allow-read',
++    '--allow-write',
++    '--allow-net',
++    '--allow-env',
++    '--allow-run',
++    '--no-check',
++    '--allow-import',
++    '--no-lock',
++    '../../app/src/main.ts',
+   }, args)
+ end
+ 

```
`passthru.example` can be omitted from the PR, I'm using it locally to test.

This skips the build step entirely, instead running from source and downloading deps at runtime. This isn't ideal, but should at least work until we have a sane way to build it in nixpkgs 😕
