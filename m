From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: don't set ExecReload if enableReload is disabled
Date: Thu, 02 May 2024 03:21:18 +0000
Message-ID: <307076.rc1587017829@nixpkgs.nixlore.dev>
In-Reply-To: <307076.rc1586999090@nixpkgs.nixlore.dev>
References: <307076@nixpkgs.nixlore.dev> <307076.rc1586999090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307076#discussion_r1587017829
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -364,7 +364,7 @@ in
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
>          ExecStart = [ "" ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}'' ];
>          # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration

Yes, I considered pointing this out here as well (as part of my review).

But I eventually decided against doing so, because of an extremely fuzzy and far fetched interpretation of that comment:

> Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration

being something like

> [Caddy] validat[es] the configuration before applying [, which] ensures we'll get a proper error that will be reported when switching to the configuration.

Caddy will never accept a broken config.

But yeah, that's really far fetched.

If you feel like updating the comment, please do :)
