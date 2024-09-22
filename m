From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Sun, 22 Sep 2024 22:45:28 +0000
Message-ID: <302442.rc1770650902@nixpkgs.nixlore.dev>
In-Reply-To: <302442.patch.be29b18ed2e3@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev> <302442.patch.be29b18ed2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#discussion_r1770650902
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7443,7 +7443,7 @@ final: prev:
>      meta.homepage = "https://github.com/ii14/neorepl.nvim/";
>    };
>  
> -  neorg = buildVimPlugin {
> +  neorg = buildNeovimPlugin {

issue: this file is generated.

We should:

- delete neorg from here
- remove it from vim-plugin-names
- add the following to the vim plugin overrides:

```nix
neorg = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.neorg };
```

(note that the `luaAttr` type has changed since #343564)
