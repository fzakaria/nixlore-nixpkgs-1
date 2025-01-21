From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Tue, 21 Jan 2025 08:55:43 +0000
Message-ID: <375423.rc1923311237@nixpkgs.nixlore.dev>
In-Reply-To: <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev> <375423.patch.c8f36994b714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#discussion_r1923311237
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -2,12 +2,15 @@
> [...]
>  }:
>  buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ];
> +  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ] ++ extraPkgs pkgs;
> +  multiPkgs = pkgs: extraLibraries pkgs;

Could end-users already do this with `overrideAttrs`?

```nix
umu-launcher.overrideAttrs (old: {
  targetPkgs = pkgs: old.targetPkgs pkgs ++ extraPkgs pkgs;
  multiPkgs = extraLibraries;
})
```

I guess doing it _safely_ could get ugly:

```nix
umu-launcher.overrideAttrs (old: {
  targetPkgs = pkgs: (old.targetPkgs or (_: [ ])) pkgs ++ extraPkgs pkgs;
  multiPkgs = pkgs: (old.multiPkgs or (_: [ ])) pkgs ++ extraLibraries pkgs;
})
```
