From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx-sso: allow using file-based secrets
Date: Sat, 02 Nov 2024 17:24:22 +0000
Message-ID: <325838.rc1826605361@nixpkgs.nixlore.dev>
In-Reply-To: <325838.patch.415acef9c908@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev> <325838.patch.415acef9c908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838#discussion_r1826605361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -37,6 +37,11 @@ in {
>          nginx-sso configuration
>          ([documentation](https://github.com/Luzifer/nginx-sso/wiki/Main-Configuration))
>          as a Nix attribute set.
> +
> +        Options containing secret data should be set to an attribute set
> +        containing the attribute `_secret` - a string pointing to a file
> +        containing the value the option should be set to. This file should be
> +        readable by `nginx-sso`.

Please add an example, alone from the description I don't understand it.
```suggestion
        Options containing secret data should be set to an attribute set
        with the attribute `_secret` which has a string assigned which points to a file
        containing the value that should be used in the end.
        This file must be readable by `nginx-sso`.
```
