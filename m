From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: don't set ExecReload if enableReload is disabled
Date: Sun, 12 May 2024 15:24:49 +0000
Message-ID: <307076.rc1597662391@nixpkgs.nixlore.dev>
In-Reply-To: <307076.rc1586799177@nixpkgs.nixlore.dev>
References: <307076@nixpkgs.nixlore.dev> <307076.rc1586799177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307076#discussion_r1597662391
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -364,7 +364,7 @@ in
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
>          ExecStart = [ "" ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}'' ];
>          # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration
> -        ExecReload = [ "" ''${cfg.package}/bin/caddy reload ${runOptions} --force'' ];
> +        ExecReload = [ "" ] ++ lib.optional cfg.enableReload ''${cfg.package}/bin/caddy reload ${runOptions} --force'';

Hmmh, I misinterpreted as a "request changes" type of review, because the old red review didn't get cleared.

I personally prefer using `lib.optional`. These are kinds of personal preferences, I usually leave it up to the authors of PRs.
