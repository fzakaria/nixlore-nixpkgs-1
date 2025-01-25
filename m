From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Sat, 25 Jan 2025 03:44:03 +0000
Message-ID: <375423.rc1929459553@nixpkgs.nixlore.dev>
In-Reply-To: <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1929459553
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,13 +2,16 @@
> [...]
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  # Use umu-launcher-unwrapped from the package args, to simplify overriding
> -  targetPkgs = _: [ umu-launcher-unwrapped ];
> +  # Use umu-launcher-unwrapped from the package args, to support overriding
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;

You've added the comment back (thanks), but not the implementation :grin: 

To be clear, you need to replace `pkgs.umu-launcher-unwrapped` with `umu-launcher-unwrapped`:

```suggestion
  targetPkgs = pkgs: [ umu-launcher-unwrapped ] ++ extraPkgs pkgs;
```

or


```suggestion
  targetPkgs = pkgs: extraPkgs pkgs ++ [
    umu-launcher-unwrapped
  ];
```

or 
```suggestion
  targetPkgs = pkgs: extraPkgs pkgs ++ [
    # Use umu-launcher-unwrapped from the package args, to support overriding
    umu-launcher-unwrapped
  ];
```

(I like the last one best, because it keeps the comment close to the relevant impl)
