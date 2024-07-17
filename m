From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Wed, 17 Jul 2024 18:42:40 +0000
Message-ID: <312050.c2234007640@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2234007640
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thanks for the many useful info again, but I think I should leave this to you.

I tried to use your animation-nvim override, but `().outPath;` doesn't eval so I commented it out. Even then I get another eval error.

diff
```diff
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 0a97354a14db..8e23f7341288 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -127,6 +127,8 @@
 ,
 }: self: super:
 {
+  animation-nvim-test = neovimUtils.buildNeovimPlugin { luaAttr = "animation-nvim-test"; };
+
   alpha-nvim = super.alpha-nvim.overrideAttrs {
     dependencies = [
       self.nvim-web-devicons # required by the startify theme
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 99fe9217c960..bae0f5b4097e 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -65,6 +65,29 @@ let
   inherit (prev) luaOlder luaAtLeast lua isLuaJIT isLua51;
 in
 {
+  animation-nvim-test = final.callPackage ({ buildLuarocksPackage, fetchFromGitHub, luaOlder, middleclass, toto }:
+    buildLuarocksPackage {
+      pname = "animation.nvim-test";
+      version = "scm-1";
+      #knownRockspec = ().outPath;
+      src = fetchFromGitHub {
+        owner = "anuvyklack";
+        repo = "animation.nvim";
+        rev = "fb77091ab72ec9971aee0562e7081182527aaa6a";
+        hash = "sha256-KyFzPI2B0ioIABnhC6MwaHYLcuUzSqCsmcGpMei4XXk=";
+      };
+
+      disabled = luaOlder "5.1";
+      propagatedBuildInputs = [ middleclass ];
+
+      meta = {
+        homepage = "https://github.com/anuvyklack/animation.nvim";
+        description = "An OOP library to create animations in Neovim.";
+        license.fullName = "MIT";
+      };
+    }
+  );
+
   argparse = prev.argparse.overrideAttrs(oa: {
 
     doCheck = true;
```
build log
```console
nixpkgs ❯ nix build .#vimPlugins.animation-nvim-test --show-trace --no-eval-cache
warning: Git tree '/home/gep/nixpkgs' is dirty
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at /nix/store/7ri1h10izzqm893zm7ms8xibbabb31ml-source/pkgs/applications/editors/vim/plugins/overrides.nix:130:25:

          129| {
          130|   animation-nvim-test = neovimUtils.buildNeovimPlugin { luaAttr = "animation-nvim-test"; };
             |                         ^
          131|

       … from call site

         at /nix/store/7ri1h10izzqm893zm7ms8xibbabb31ml-source/lib/trivial.nix:955:7:

          954|     { # TODO: Should we add call-time "type" checking like built in?
          955|       __functor = self: f;
             |       ^
          956|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/7ri1h10izzqm893zm7ms8xibbabb31ml-source/pkgs/applications/editors/neovim/build-neovim-plugin.nix:13:3:

           12|   # luaPackages
           13|   {
             |   ^
           14|     # the lua attribute name that matches this vim plugin. Both should be equal

       … from call site

         at /nix/store/7ri1h10izzqm893zm7ms8xibbabb31ml-source/pkgs/applications/editors/neovim/build-neovim-plugin.nix:32:18:

           31|
           32|       finalDrv = toVimPlugin (luaDrv.overrideAttrs(oa: attrs // {
             |                  ^
           33|           nativeBuildInputs = oa.nativeBuildInputs or [] ++ [

       … while calling 'toVimPlugin'

         at /nix/store/7ri1h10izzqm893zm7ms8xibbabb31ml-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:416:17:

          415|
          416|   toVimPlugin = drv:
             |                 ^
          417|     drv.overrideAttrs(oldAttrs: {

       error: value is a function while a set was expected
```
This is getting a little out of scope of the original issue, maybe you should create a new one for generally refactoring neovim plugins made in lua.
