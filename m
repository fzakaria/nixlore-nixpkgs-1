From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updatecli: improve package quality
Date: Fri, 14 Jun 2024 06:30:32 +0000
Message-ID: <315979.rc1639331938@nixpkgs.nixlore.dev>
In-Reply-To: <315979.rc1639037790@nixpkgs.nixlore.dev>
References: <315979@nixpkgs.nixlore.dev> <315979.rc1639037790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315979#discussion_r1639331938
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
> @@ -52,9 +61,10 @@ buildGoModule rec {
>        Updatecli is a command-line tool used to define and apply update strategies.
>      '';
>      homepage = "https://www.updatecli.io";
> -    changelog = "https://github.com/updatecli/updatecli/releases/tag/v${version}";
> +    changelog = "https://github.com/updatecli/updatecli/releases/tag/${src.rev}";
>      license = licenses.asl20;
>      mainProgram = "updatecli";
> +    platforms = platforms.linux;

I don't see anyone explicitly excluding wasi anywhere. Since it's not an official platforms does it makes sense to exclude it? It might be more work in future to remove all the platforms restriction if someone actually want to support wasi. i.e. the "unix" platform will also not allow builds on windows in future, which we might support to some basic extend in 1 or 2 years: https://github.com/NixOS/nix/pulls?q=is%3Apr+is%3Aopen+windows
