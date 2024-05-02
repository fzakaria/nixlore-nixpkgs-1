From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: don't set ExecReload if enableReload is disabled
Date: Thu, 02 May 2024 02:38:51 +0000
Message-ID: <307076.rc1586999090@nixpkgs.nixlore.dev>
In-Reply-To: <307076.patch.0244a8d5d771@nixpkgs.nixlore.dev>
References: <307076@nixpkgs.nixlore.dev> <307076.patch.0244a8d5d771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307076#discussion_r1586999090
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -364,7 +364,7 @@ in
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
>          ExecStart = [ "" ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}'' ];
>          # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration

It is a mistake to add this comment in https://github.com/NixOS/nixpkgs/pull/217536. See https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1175279412.

While it is not relevant to this PR, it would be good to remove this comment.
