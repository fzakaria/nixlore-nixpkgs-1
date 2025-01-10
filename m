From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gx-nvim: init at 2025-01-07
Date: Fri, 10 Jan 2025 09:45:50 +0000
Message-ID: <372609.rc1910103104@nixpkgs.nixlore.dev>
In-Reply-To: <372609.patch.7ef83af8e445@nixpkgs.nixlore.dev>
References: <372609@nixpkgs.nixlore.dev> <372609.patch.7ef83af8e445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372609#discussion_r1910103104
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

```suggestion
+    app = "@xdg-utils@/bin/xdg-open"
```
