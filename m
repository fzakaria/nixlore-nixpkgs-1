From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sun, 18 Feb 2024 07:07:57 +0000
Message-ID: <286672.rc1493629459@nixpkgs.nixlore.dev>
In-Reply-To: <286672.rc1479324588@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev> <286672.rc1479324588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#discussion_r1493629459
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -241,6 +241,20 @@ in {
> [...]
> +      type = types.bool;
> +
> +      description = lib.mdDoc ''
> +        Remembers the last chosen systemd-boot entry. For example, given entries A and B. If B is
> +	is selected, next boot B will automatically be highlighted instead of the latest generation.
> +	This is done by setting `default @saved` within the systemd-boot config.
> +
> +	This option will not work properly unless `boot.loader.canTouchEfiVariables = true`

The assertions are just another module defined in `nixos/modules/misc/assertions.nix`; the `message` is thrown if the `assertion` value is false. Something like this should work:
```
      {
        assertion = config.boot.loader.systemd-boot.rememberLastChoice -> config.boot.loader.efi.canTouchEfiVariables;
        message = "systemd-boot rememberLastChoice requires mutable EFI variables.";
      }
```
`->` is just the logical implication operator and is often used in assertions. It's the same as `!a || b` i.e only enforce that b is true if a is also true. It just makes the intended behavior more obvious.
