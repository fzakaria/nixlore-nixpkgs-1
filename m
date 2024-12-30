From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 30 Dec 2024 16:41:14 +0000
Message-ID: <369283.rc1899665165@nixpkgs.nixlore.dev>
In-Reply-To: <369283.r2525777125@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.r2525777125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1899665165
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,35 @@
> [...]
> +    file
> +    perl
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs scripts/package
> +    HOME=$(pwd) just install
> +  '';

Overriding entire phases seem really weird to me, especially since there are hooks for `just` that run such commands.

```suggestion
  prePatch = ''
    patchShebangs scripts/package
  '';
  
  postPatch = ''
    export HOME=$(mktemp -d)
  '';
```
