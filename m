From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 15 Nov 2024 15:27:48 +0000
Message-ID: <287236.rc1844025622@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1844025622
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -7,162 +7,596 @@
> [...]
> +              autoStart = mkOption {
> +                type = bool;
> +                default = true;
>                  description = ''
> -                  Directory storing the netbird configuration.
> +                  Start the service with the system.
> +
> +                  As of 2024-02-13 it is not possible to start a Netbird client daemon without immediately

There is an `disable-auto-connect` flag but it seems to only apply to `netbird up`, the link however seems to have run stale as there is no mention of such a feature being planned as far as I can see.
