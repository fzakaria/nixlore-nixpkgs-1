From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Sun, 25 May 2025 07:02:23 +0000
Message-ID: <320917.rc2106106755@nixpkgs.nixlore.dev>
In-Reply-To: <320917.rc2105863117@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev> <320917.rc2105863117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#discussion_r2106106755
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zram-as-tmp.nix b/nixos/modules/system/boot/zram-as-tmp.nix
> @@ -0,0 +1,105 @@
> [...]
> +          mount-point = "/tmp";
> +          zram-size = cfgz.zram-size;
> +          compression-algorithm = cfgz.compression-algorithm;
> +          options = cfgz.options;
> +          fs-type = cfgz.fs-type;
> +        };
> +      };
> +    systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ] ++ config.system.fsPackages;

Well the zram-generator module already has:

```
systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
```

But for now, this way also works
