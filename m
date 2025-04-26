From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anubis: Fix defaultOptions not applying user-defined settings
Date: Sat, 26 Apr 2025 22:31:07 +0000
Message-ID: <398790.rc2061666691@nixpkgs.nixlore.dev>
In-Reply-To: <398790.rc2061629100@nixpkgs.nixlore.dev>
References: <398790@nixpkgs.nixlore.dev> <398790.rc2061629100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398790#discussion_r2061666691
X-GitHub-Login: isabelroses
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

I'll take a look into this later. :D
