From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 25 Oct 2023 21:15:18 +0000
Message-ID: <262790.rc1372334086@nixpkgs.nixlore.dev>
In-Reply-To: <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1372334086
X-GitHub-Login: h7x4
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

Maybe this would be easier to read and edit if it was structured as a pipeline?

```suggestion
      (pipe cfg.extraRules [
        (filter (rule: length rule.commands != 0))
        (map (rule: [
          (map (user: "${toUserString user}     ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}") rule.users)
          (map (group: "${toGroupString group}  ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}") rule.groups)
        ]))
        flatten
        (concatStringsSep "\n")
        (x: x + "\n")
      ])
```
