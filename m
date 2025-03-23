From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Sun, 23 Mar 2025 22:04:24 +0000
Message-ID: <392471.rc2009268926@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.f9af047fc043@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.f9af047fc043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009268926
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
> @@ -0,0 +1,48 @@
> [...]
> +      "telescope-manix"
> +      "telescope-nvim"
> +    ];
> +    toVimPackage =
> +      name:
> +      buildNeovimPlugin {
> +        luaAttr = luaPackages.${name};
> +      };

At this point, we could probably just inline this into the `genAttrs` expression? I don't think having a `toVimPackage` binding adds any readability anymore.

```nix
lib.genAttrs luarocksPackageNames (
  name:
  buildNeovimPlugin {
    luaAttr = luaPackages.${name};
  }
)
```
