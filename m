From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 25 Oct 2023 22:04:02 +0000
Message-ID: <262790.rc1372369630@nixpkgs.nixlore.dev>
In-Reply-To: <262790.rc1372334086@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.rc1372334086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1372369630
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -197,39 +205,52 @@ in
> [...]
> +          map (
> +            rule: optionals (length rule.commands != 0) [
> +              (map (user: "${toUserString user}	${rule.host}=(${rule.runAs})	${toCommandsString rule.commands}") rule.users)
> +              (map (group: "${toGroupString group}	${rule.host}=(${rule.runAs})	${toCommandsString rule.commands}") rule.groups)
> +            ]
> +          ) cfg.extraRules
> +        )
> +      ) + "\n")

Oh, TIL about `lib.trivial.pipe`.  Looks good, but I'll check that locally first  :+1:
