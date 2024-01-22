From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 22 Jan 2024 12:09:47 +0000
Message-ID: <279789.rc1461770636@nixpkgs.nixlore.dev>
In-Reply-To: <279789.r1836321455@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.r1836321455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1461770636
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -118,3 +118,74 @@ the latest kernel version that ZFS is compatible with may decrease over time.
> [...]
> +
> +To make custom EDID binaries discoverable you should first create a derivation storing them at
> +`/lib/firmware/edid/` and secondly add that derivation to `hardware.firmware` NixOS option.
> +
> +```nix
> +{
> +  hardware.firmware = [
> +   (pkgs.runCommandNoCC "edid-custom" {} ''

```suggestion
   (pkgs.runCommand "edid-custom" {} ''
```

NoCC is the default.
