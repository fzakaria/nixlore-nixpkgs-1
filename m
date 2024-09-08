From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 3.0.2 -> 3.2.0, respect `NIXOS_OZONE_WL`
Date: Sun, 08 Sep 2024 05:55:10 +0000
Message-ID: <340443.rc1749090552@nixpkgs.nixlore.dev>
In-Reply-To: <340443.rc1749088643@nixpkgs.nixlore.dev>
References: <340443@nixpkgs.nixlore.dev> <340443.rc1749088643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340443#discussion_r1749090552
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zettlr/generic.nix b/pkgs/applications/misc/zettlr/generic.nix
> @@ -19,21 +21,27 @@ in
> [...]
> +  extraPkgs = pkgs: [
> +    pkgs.texliveMedium
> +    pkgs.pandoc
> +  ];
>  
>    extraInstallCommands = ''
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/zettlr \

Is this normal?
```
total 16
dr-xr-xr-x 2 root root 4096 Dec 31  1969 .
dr-xr-xr-x 4 root root 4096 Dec 31  1969 ..
-r-xr-xr-x 1 root root  279 Dec 31  1969 zettlr
lrwxrwxrwx 1 root root   62 Dec 31  1969 .zettlr-wrapped -> /nix/store/igi5gk4k3nyszmw53rsn2pfhwnxj85c4-zettlr-3.2.0-bwrap
```
