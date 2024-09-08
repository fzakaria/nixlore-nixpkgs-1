From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 3.0.2 -> 3.2.0, respect `NIXOS_OZONE_WL`
Date: Sun, 08 Sep 2024 05:50:52 +0000
Message-ID: <340443.rc1749089484@nixpkgs.nixlore.dev>
In-Reply-To: <340443.rc1749088643@nixpkgs.nixlore.dev>
References: <340443@nixpkgs.nixlore.dev> <340443.rc1749088643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340443#discussion_r1749089484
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

Ah, I'm not sure as most AppImages have the setup hook and wrapProgram.
