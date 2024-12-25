From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wootility: 4.6.21 -> 4.7.2; wooting-udev-rules: update to latest recommended rules
Date: Wed, 25 Dec 2024 10:42:21 +0000
Message-ID: <357836.rc1897312754@nixpkgs.nixlore.dev>
In-Reply-To: <357836.patch.b325158bc2a6@nixpkgs.nixlore.dev>
References: <357836@nixpkgs.nixlore.dev> <357836.patch.b325158bc2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357836#discussion_r1897312754
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -1,7 +1,6 @@
>  { config, lib, pkgs, ... }:
>  {
> -  options.hardware.wooting.enable = lib.mkEnableOption ''support for Wooting keyboards.
> -    Note that users must be in the "input" group for udev rules to apply'';
> +  options.hardware.wooting.enable = lib.mkEnableOption "Support for Wooting keyboards.";

```suggestion
  options.hardware.wooting.enable = lib.mkEnableOption "support for Wooting keyboards";
```
`mkEnableOption` makes the sentence automatically

https://github.com/NixOS/nixpkgs/blob/1b0e57933c5cc61ebae72e4d977809c8979f4a7e/lib/options.nix#L98-L105
