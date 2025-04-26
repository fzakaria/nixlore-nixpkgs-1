From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anubis: Fix defaultOptions not applying user-defined settings
Date: Sat, 26 Apr 2025 22:16:17 +0000
Message-ID: <398790.rc2061640286@nixpkgs.nixlore.dev>
In-Reply-To: <398790.rc2061629100@nixpkgs.nixlore.dev>
References: <398790@nixpkgs.nixlore.dev> <398790.rc2061629100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398790#discussion_r2061640286
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -224,6 +238,9 @@ in
>          and socket paths.
>        '';
>        type = types.attrsOf (types.submodule (commonSubmodule false));
> +
> +      # Merge defaultOptions into each instance
> +      apply = (i: lib.mapAttrs (_: instance: lib.recursiveUpdate cfg.defaultOptions instance) i);

I mean, it does partially make `mkDefaultOption` reduntant, but it's unfortunately it is still needed the way the module is currently set up, since each instance has it's own defaults for the defined settings and those will overwrite the ones set in `cfg.defaultOptions`. I couldn't think of a better way to do this without completely re-doing the options definitions, which I didn't want to do for a quick fix. But, to be fair, I'm not the best with nix, so if you have any ideas for how to do this better I'd be more than happy to give them a shot!
