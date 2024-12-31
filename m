From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Tue, 31 Dec 2024 17:10:36 +0000
Message-ID: <320917.rc1900202493@nixpkgs.nixlore.dev>
In-Reply-To: <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev> <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#discussion_r1900202493
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zram-as-tmp.nix b/nixos/modules/system/boot/zram-as-tmp.nix
> @@ -0,0 +1,96 @@
> [...]
> +           Large Nix builds can fail if the mounted zram device is not large enough.
> +           In such a case either increase the zramSettings.zram-size or disable this option.
> +           :::
> +        '';
> +      };
> +
> +      zramSettings = {
> +        zram-size = mkOption {

```suggestion
        zram-size = lib.mkOption {
```
