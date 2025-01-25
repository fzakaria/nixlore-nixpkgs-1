From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Sat, 25 Jan 2025 03:55:32 +0000
Message-ID: <375423.rc1929463688@nixpkgs.nixlore.dev>
In-Reply-To: <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1929463688
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,13 +2,21 @@
> [...]
> -  targetPkgs = _: [ umu-launcher-unwrapped ];
> +  targetPkgs =
> +    pkgs:
> +    [
> +      # Use umu-launcher-unwrapped from the package args, to support overriding
> +      umu-launcher-unwrapped
> +    ]
> +    ++ extraPkgs pkgs;

Wow nixfmt has made that ugly :boom: :fire_engine: 

IDK if this is still the case, but it used to format things nicer if you made the list-literal the last part of the expression:

```suggestion
  targetPkgs = pkgs: extraPkgs pkgs ++ [
    # Use umu-launcher-unwrapped from the package args, to support overriding
    umu-launcher-unwrapped
  ];
```

No big deal, either way :slightly_smiling_face:
