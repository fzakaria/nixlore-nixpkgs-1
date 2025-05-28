From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:14:41 +0000
Message-ID: <411780.rc2112671206@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112671206
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nufetch/lib/config-maker.nix b/nixos/modules/programs/nufetch/lib/config-maker.nix
> @@ -0,0 +1,46 @@
> +{ cfg, lib, ... }:
> +let
> +  configLines = (
> +    lib.filter (x: x != null) [
> +      (if cfg.os then ''info "OS" distro'' else null)

This can probably be simplified a lot by using something like this
```suggestion
    [
      (lib.optionalString cfg.os ''  info "OS" distro\n'')
```
