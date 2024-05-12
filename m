From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Sun, 12 May 2024 21:04:42 +0000
Message-ID: <310631.rc1597713772@nixpkgs.nixlore.dev>
In-Reply-To: <310631.rc1597709380@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev> <310631.rc1597709380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631#discussion_r1597713772
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
> @@ -18,26 +18,96 @@ let cfg = config.services.libinput;
> [...]
> +        description = ''
> +            Cursor acceleration (how fast speed increases from minSpeed to maxSpeed).
> +            This only applies to the flat or adaptive profile.
> +          '';
> +      };
> +
> +      accelPointsFallback = mkOption {
> +        type = types.nullOr types.str;

I can see the reason for changing the types, and had considered it. I prioritized consistency with the pre-existing options, as there are already very similar options in the same module that are typed as `str`. Would it be better to ignore them?
