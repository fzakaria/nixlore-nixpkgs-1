From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:20:15 +0000
Message-ID: <261947.rc1387534938@nixpkgs.nixlore.dev>
In-Reply-To: <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev> <261947.patch.d78769520db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#discussion_r1387534938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16245,15 +16245,57 @@ with pkgs;
> [...]
> +  # Has to match the default gcc so that there are no linking errors when
> +  # using C/C++ libraries in D packages
> +  gdc = gdc13;
>    gdc11 = wrapCC (gcc11.cc.override {
>      name = "gdc";
> -    langCC = false;
> -    langC = false;
> +    langCC = true; # required to bootstrap newer gdc

```suggestion
    langCC = true; # required to bootstrap newer gdc
```

It would be better to make this an `assert` instead of a comment.
