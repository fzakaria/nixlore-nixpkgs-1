From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Mon, 07 Oct 2024 20:20:09 +0000
Message-ID: <344327.rc1790824407@nixpkgs.nixlore.dev>
In-Reply-To: <344327.rc1789257231@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.rc1789257231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1790824407
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +              so if you want something to appear after all the NixOS entries,
> +              it should start with {file}`o` or onwards.
> +
> +              See also {option}`boot.loader.systemd-boot.sortKey`..
> +            '';
> +          };
> +
> +          cleanName = mkOption {

I went a head and did something slightly nicer:

```nix
{
  systemd-boot.windows."11".efiDeviceHandle = "foo";
}
```

I feel this is the cleanest solution. The most common usecase is still the simplest one, but the filename becomes an implementation detail while the title can be overridden just like you requested.
