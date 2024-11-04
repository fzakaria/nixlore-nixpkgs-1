From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx-sso: allow using file-based secrets
Date: Mon, 04 Nov 2024 11:13:00 +0000
Message-ID: <325838.rc1827565982@nixpkgs.nixlore.dev>
In-Reply-To: <325838.rc1826605361@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev> <325838.rc1826605361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838#discussion_r1827565982
X-GitHub-Login: ambroisie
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

I find that somewhat surprising, this is a know pattern, IIRC I had taken this description verbatim from GitLab's module.

I'm not a _big_ fan of your rephrasing, how about:
```suggestion
        Options containing secret data should be set to an attribute set
        with the singleton attribute `_secret` - a string value set to the path
        to the file containing the secret value which should be used in the
        configuration. This file should be readable by `nginx-sso`.
```
