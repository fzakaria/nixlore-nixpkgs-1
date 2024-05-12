From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: don't set ExecReload if enableReload is disabled
Date: Sun, 12 May 2024 15:19:35 +0000
Message-ID: <307076.rc1597657234@nixpkgs.nixlore.dev>
In-Reply-To: <307076.rc1586799177@nixpkgs.nixlore.dev>
References: <307076@nixpkgs.nixlore.dev> <307076.rc1586799177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307076#discussion_r1597657234
X-GitHub-Login: drupol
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

Technically both solutions are valid and this is mostly an opinionated change.

I see that many people are making mistakes in `nixpkgs`, mixing the use of `lib.optional` and `lib.optionals`. For all these reasons, I think using `lib.optionals` when dealing with an attributes which is a list makes more sense.

Also, using `lib.optionals` reduce the cognitive load for newcomers since the brackets needs to be explicitly added.

In any case, this won't prevent me from sleeping if you don't do the change, it's just based on my thin experience in the Nix world.
