From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:09:51 +0000
Message-ID: <398587.rc2347233816@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347233816
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/lib.nix b/nixos/modules/services/networking/firewalld/lib.nix
> @@ -0,0 +1,55 @@
> [...]
> +              to = mkOption { type = port; };
> +            };
> +          });
> +        in
> +        if optional then (nullOr type) else type;
> +      description = "";
> +      apply =
> +        value: if builtins.isAttrs value then "${toString value.from}-${toString value.to}" else value;

Doing this normalisation in the option's `apply` is convenient.

However, I wonder whether users would be confused if they _read_ the final value, expecting to find a list of ints and attrs, but instead find a list of ints and strings.

E.g. they might read this value to re-use it in another option, or for a `mkIf` condition, etc.

It may be less confusing if we do this stringification later, when consuming the option.
