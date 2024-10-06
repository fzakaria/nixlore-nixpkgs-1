From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Sun, 06 Oct 2024 21:21:56 +0000
Message-ID: <344327.rc1789257231@nixpkgs.nixlore.dev>
In-Reply-To: <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1789257231
X-GitHub-Login: Scrumplex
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

I feel like the meaning of this should be flipped, i.e.

```nix
{
  "windows-11" = {
    title = "Windows 11";
    efiDeviceHandle = "foo";
  };
}
```

While this means that this isn't a sleek one liner anymore, it would align it more with `boot.loader.systemd-boot.extraEntries`.
