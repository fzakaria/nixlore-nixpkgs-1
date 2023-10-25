From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:23:40 +0000
Message-ID: <263375.rc1372229611@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372193922@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372193922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372229611
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,59 @@
> [...]
> +    assertions = map
> +      (user: {
> +        assertion = config.users.users ? ${user};
> +        message = ''
> +          The user '${user}' intends to use BenchExec (via `${opt.users}`), but is not configured via `${options.users.users}`.
> +        '';
> +      })
> +      cfg.users;

Not supported, since I don't know how (it's not possible?) to configure `Delegate=yes` for their units via configuration. Maybe this could be worked around by some magic that runs at system boot, but I do not want to go that far.
