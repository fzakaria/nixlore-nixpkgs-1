From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: set build version and channel
Date: Wed, 09 Jul 2025 18:28:34 +0000
Message-ID: <420648.rc2195715531@nixpkgs.nixlore.dev>
In-Reply-To: <420648.rc2194417874@nixpkgs.nixlore.dev>
References: <420648@nixpkgs.nixlore.dev> <420648.rc2194417874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420648#discussion_r2195715531
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -18,6 +18,14 @@ buildGoModule rec {
> [...]
>    vendorHash = "sha256-lY24TtW4vpMRUzOZmeX3Ip9ikUc4z1HG49DpeECExdk=";
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=v${version}"
> +    "-X github.com/AdguardTeam/AdGuardHome/internal/version.channel=release"
> +    "-X github.com/AdguardTeam/AdGuardHome/internal/version.committime=315532800"

Looking at the code where it's used, we can just remove it. It's only used for verbose logging.

https://github.com/AdguardTeam/AdGuardHome/blob/bd3774ed69622f69e5c09b35132a4d326619627a/internal/version/version.go#L176-L186
