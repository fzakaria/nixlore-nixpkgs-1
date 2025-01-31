From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 14:21:02 +0000
Message-ID: <372170.rc1937394043@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1907807066@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1907807066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1937394043
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = ''
> +        Declares systemd socket units. Names will be prefixed by the service name / path.
> +
> +        See {option}`systemd.services`.
> +      '';
> +      type = types.lazyAttrsOf types.deferredModule;
> +      default = { };
> +    };

Confused that for `systemd.packages` for a sec. I suppose that could perhaps be done by transforming the units to add a prefix to their names. Not sure if that can be done reliably.
`systemd.packages` is not something to scope in for now.
(It's also not portable, replacing the process options, but portability is optional anyway.)
