From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Thu, 24 Oct 2024 10:50:13 +0000
Message-ID: <350737.rc1814746094@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1814746094
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics/default.nix b/nixos/modules/services/databases/victoriametrics/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +      description = ''
> +        Port to listen on.
> +      '';
> +    };
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

In order to be as consistent with Prometheus as possible, I have separated the `port` from the `listenAddress`. This is a breaking change, and I can revert this change if there are any issues.
