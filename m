From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: cannot get `cord-server` executable path
Date: Sun, 06 Apr 2025 09:33:24 +0000
Message-ID: <396513.rc2030095424@nixpkgs.nixlore.dev>
In-Reply-To: <396513.patch.e1acb3b1f1a8@nixpkgs.nixlore.dev>
References: <396513@nixpkgs.nixlore.dev> <396513.patch.e1acb3b1f1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396513#discussion_r2030095424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
> @@ -50,7 +50,7 @@ vimUtils.buildVimPlugin {
>    postPatch = ''
>      substituteInPlace lua/cord/server/fs/init.lua \
>        --replace-fail \
> -        "or M.get_data_path()" \
> +        "M.get_data_path()" \
>          "'${cord-server}'"

```suggestion
        "or M.get_data_path()" \
        "or '${cord-server}'"
```
We need to get the `or` back in, otherwise, we would also replace the statement [on line 8](https://github.com/vyfor/cord.nvim/blob/4dc4f3903d6e10dde7e5f0609f3db4a197072239/lua/cord/server/fs/init.lua#L8) which was not the intent.
