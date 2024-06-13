From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updatecli: improve package quality
Date: Thu, 13 Jun 2024 23:16:49 +0000
Message-ID: <315979.rc1639037790@nixpkgs.nixlore.dev>
In-Reply-To: <315979.patch.cdf10e27a997@nixpkgs.nixlore.dev>
References: <315979@nixpkgs.nixlore.dev> <315979.patch.cdf10e27a997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315979#discussion_r1639037790
X-GitHub-Login: h7x4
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

This seems to support macos as well

```suggestion
    platforms = platforms.unix;
```
