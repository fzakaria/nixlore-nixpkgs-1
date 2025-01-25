From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Sat, 25 Jan 2025 02:56:18 +0000
Message-ID: <375423.rc1929443846@nixpkgs.nixlore.dev>
In-Reply-To: <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1929443846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,13 +2,15 @@
> [...]
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  # Use umu-launcher-unwrapped from the package args, to simplify overriding
> -  targetPkgs = _: [ umu-launcher-unwrapped ];
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;
> +  multiPkgs = extraLibraries;

Needs to take https://github.com/NixOS/nixpkgs/pull/375588 into account.

I think this formatting may be nicer, too:
```suggestion
  targetPkgs = pkgs: extraPkgs pkgs ++ [
    # Use umu-launcher-unwrapped from the package args, to support overriding
    umu-launcher-unwrapped
  ];
  multiPkgs = extraLibraries;
```

But the key thing is to use `umu-launcher-unwrapped` not `pkgs.umu-launcher-unwrapped`.
