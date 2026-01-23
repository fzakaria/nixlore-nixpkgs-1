From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Fri, 23 Jan 2026 21:10:41 +0000
Message-ID: <359882.rc2722855148@nixpkgs.nixlore.dev>
In-Reply-To: <359882.patch.a8413bf80526@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev> <359882.patch.a8413bf80526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#discussion_r2722855148
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1006,6 +1079,16 @@ in
>                      Extra options to append to the last column of the generated crypttab file.
>                    '';
>                  };
> +
> +                timeout = mkOption {
> +                  type = types.nullOr types.ints.positive;
> +                  default = luks.timeout;
> +                  defaultText = "boot.initrd.luks.timeout";

```suggestion
                  defaultText = "{option}`boot.initrd.luks.timeout`";
```
