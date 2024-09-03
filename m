From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:56:57 +0000
Message-ID: <338579.rc1741342321@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741327909@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741327909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741342321
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -70,30 +238,30 @@ in
> [...]
>        group = mkOption {
>          type = types.str;
> -        default = "nogroup";
> +        default = "syncplay";
>          description = ''
>            Group to use when running Syncplay.
>          '';
>        };

Something along those lines, yes. But `StateDirectory` and `WorkingDirectory` don’t require `DynamicUser`. Possibly you’d want to make the persistent state path options take absolute paths instead in this case and just have users specify `%S/syncplay/…` for the common case rather than setting `WorkingDirectory`; that might be a good idea in general regardless of approach taken. Anyway, there are many services that only support `DynamicUser`, and users with highly‐specialized needs can override the systemd unit settings, so I don’t think it’s worth spending much complexity supporting a theoretical use‐case.
