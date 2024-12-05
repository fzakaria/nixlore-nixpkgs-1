From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Thu, 05 Dec 2024 11:49:47 +0000
Message-ID: <361750.rc1871234645@nixpkgs.nixlore.dev>
In-Reply-To: <361750.patch.556a52ac2718@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev> <361750.patch.556a52ac2718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#discussion_r1871234645
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -1,14 +1,19 @@
> [...]
>    nix,
> -  nixos-rebuild,
>    python3,
>    python3Packages,
>    runCommand,
> +  scdoc,
>    withNgSuffix ? true,
> +  withShellFiles ? (stdenv.buildPlatform.canExecute stdenv.hostPlatform),

*Technically*, we can install the manpage despite the conditional here.
