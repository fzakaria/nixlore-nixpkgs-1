From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Tue, 03 Sep 2024 01:30:08 +0000
Message-ID: <338579.rc1741330843@nixpkgs.nixlore.dev>
In-Reply-To: <338579.rc1741327909@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.rc1741327909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741330843
X-GitHub-Login: Assistant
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

The `--rooms-db-file` and `--stats-db-file` flags do introduce long-term state to the service which wasn't present when the original module was made. I was under the assumption that `DynamicUser` and `StateDirectory` would allow such state to persist, is that not the case?
