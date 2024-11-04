From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx-sso: allow using file-based secrets
Date: Mon, 04 Nov 2024 17:06:11 +0000
Message-ID: <325838.rc1828077707@nixpkgs.nixlore.dev>
In-Reply-To: <325838.rc1826605361@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev> <325838.rc1826605361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838#discussion_r1828077707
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

It should not be readable but nginx-sso, it must be, otherwise it won't work.
Otherwise alright, but I still think that an example speaks better than the text.

GitLab is a rather complex service and every other service is doing that pattern slightly different, eg Grafana which uses special builtin magic patterns.
