From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 12:39:47 +0000
Message-ID: <333390.rc1734602916@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734602916
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.foot;
> +
> +  settingsFormat = pkgs.formats.iniWithGlobalSection { listsAsDuplicateKeys = true; };

Since the global section can also be explicitly named `[main]`, I think it is better to use `pkgs.formats.ini` because it is much more intuitive to set the value of `settings`.

```nix
settings = {
  main = { key1 = "value1"; };
  sectionFoo = { key2 = "value2"; };
};
```

vs

```nix
settings = {
  globalSection = { key1 = "value1"; };
  sections = {
    sectionFoo = { key2 = "value2"; };
  };
};
```
