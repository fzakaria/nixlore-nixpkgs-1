From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 19:09:20 +0000
Message-ID: <267983.rc1409751819@nixpkgs.nixlore.dev>
In-Reply-To: <267983.rc1409616618@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.rc1409616618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409751819
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -258,42 +246,60 @@ in
> [...]
> +              cat ${nslcdConfig}
> +              test -z '${cfg.bind.distinguishedName}' -o ! -f '${cfg.bind.passwordFile}' ||
> +              printf 'bindpw %s\n' "$(cat '${cfg.bind.passwordFile}')"
> +              test -z '${cfg.daemon.rootpwmoddn}' -o ! -f '${cfg.daemon.rootpwmodpwFile}' ||
> +              printf 'rootpwmodpw %s\n' "$(cat '${cfg.daemon.rootpwmodpwFile}')"
> +            } >"$conf"
> +            mv -fT "$conf" /run/nslcd/nslcd.conf
> +          '';

None of these services have tests, so I'm more hestitant to change them to tmpfiles rules. However, if you're interested in doing that I'd be glad to help review!
