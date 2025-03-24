From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:51:04 +0000
Message-ID: <392471.rc2009387115@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.9cc633bc97d9@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.9cc633bc97d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009387115
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
> @@ -47,6 +47,7 @@ self: super:
>        "coc-wxml"
>        "coc-yaml"
>        "coc-yank"
> +      "@yaegassy/coc-nginx"

Won't this result in a package attr `"@yaegassy/coc-nginx"`, while currently the attr is `coc-nginx`?

I guess one way we could solve this would be to use the substring after the last `/` as the attr name, or we could have a list to use with `genAttrs` and another _set_ to use with `mapAttrs`?

```nix
nodePluginsSet =
  lib.genAttrs nodePackageNames lib.id
  // {
    coc-nginx = "@yaegassy/coc-nginx";
  };
```

```nix
builtins.mapAttrs (
  attrName: name:
  buildVimPlugin {/* ... */}
) nodePluginsSet
```
