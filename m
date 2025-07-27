From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: set build version and channel
Date: Sun, 27 Jul 2025 02:27:34 +0000
Message-ID: <420648.rc2233599644@nixpkgs.nixlore.dev>
In-Reply-To: <420648.patch.9690ee771017@nixpkgs.nixlore.dev>
References: <420648@nixpkgs.nixlore.dev> <420648.patch.9690ee771017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420648#discussion_r2233599644
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -19,6 +19,13 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-9w2P3kNSf8I6tGq3K0ULoV+qeq3rUzrevDC+mktfsis=";
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=v${version}"

```suggestion
    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=v${finalAttrs.version}"
```
