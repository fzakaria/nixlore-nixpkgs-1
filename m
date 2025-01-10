From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gx-nvim: init at 2025-01-07
Date: Fri, 10 Jan 2025 10:28:01 +0000
Message-ID: <372609.rc1910163896@nixpkgs.nixlore.dev>
In-Reply-To: <372609.rc1910103104@nixpkgs.nixlore.dev>
References: <372609@nixpkgs.nixlore.dev> <372609.rc1910103104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372609#discussion_r1910163896
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/gx-nvim/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/gx-nvim/fix-paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/lua/gx/init.lua
> ++++ b/lua/gx/init.lua
> +@@ -73,7 +73,7 @@ local function get_open_browser_app()
> +   if sysname == "Darwin" then
> +     app = "open"
> +   elseif sysname == "Linux" then
> +-    app = "xdg-open"
> ++    app = "@xdg-open@"

`substituteAll` takes a patch as input and a list of key-value pairs.
It will then substitute each `@keyX@`, `@keyY@`... occurences with `valueX`, `valueY`...
So here, it will substitute `@xdg-utils@` with the string evaluation of `pkgs.xdg-utils`, i.e. in practice `/nix/store/xxxxxxxxxx-xdg-utils-1.0.0`.
