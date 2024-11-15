From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: Add Update on Shutdown
Date: Fri, 15 Nov 2024 21:25:22 +0000
Message-ID: <354443.rc1844522694@nixpkgs.nixlore.dev>
In-Reply-To: <354443.patch.555b3e59e0b6@nixpkgs.nixlore.dev>
References: <354443@nixpkgs.nixlore.dev> <354443.patch.555b3e59e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354443#discussion_r1844522694
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -158,113 +180,185 @@ in {
> [...]
> +                ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
> +              ${lib.optionalString (cfg.rebootWindow != null) ''
> +                elif [ "''${do_reboot}" != true ]; then
> +                  echo "Outside of configured reboot window, skipping."
> +              ''}
> +              else
> +                ${shutdown} -r +1
> +              fi

Would you be OK to pull this out to a separate .bash file? It would need to be passed (or `--replace-fail`ed) a bunch (which is unfortunate), but it would be easier to review and lint/format with tools like `shfmt` and `shellcheck`. Not a show-stopper, though.
