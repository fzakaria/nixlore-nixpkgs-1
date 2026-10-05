From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Mon, 05 Oct 2026 22:14:46 +0000
Message-ID: <544377.rc4189406513@nixpkgs.nixlore.dev>
In-Reply-To: <544377.patch.fe08ca5a2976@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.patch.fe08ca5a2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r4189406513
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005221446.aByWpKunZfx3w8pBLkMaggaL9OUdJn_nQ1hVszMwkKo@z>

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -57,11 +58,42 @@ in
> [...]
> +          }
> +        ];
> +      };
> +    };
> +
> +    security.pam.services.login = {
>        # See https://github.com/coastalwhite/lemurs/issues/166
>        setLoginUid = false;

but then `setLoginUid = false;` will no longer affect `security.pam.services.lemurs` ? is that correct? this disables `pam_loginuid` for all console/getty logins.
