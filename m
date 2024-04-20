From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: support aarch64-darwin platform
Date: Sat, 20 Apr 2024 13:58:11 +0000
Message-ID: <305559.rc1573292929@nixpkgs.nixlore.dev>
In-Reply-To: <305559.patch.c8e0d1a11eb2@nixpkgs.nixlore.dev>
References: <305559@nixpkgs.nixlore.dev> <305559.patch.c8e0d1a11eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305559#discussion_r1573292929
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -159,7 +159,8 @@ let
>              --replace-fail 'dumb-init = "*"' "" \
>              --replace-fail 'djangorestframework-guardian' 'djangorestframework-guardian2' \
>              --replace-fail 'version = "4.9.4"' 'version = "*"' \
> -            --replace-fail 'version = "<2"' 'version = "*"'
> +            --replace-fail 'version = "<2"' 'version = "*"' \
> +            --replace-fail '{ version = "5.0.0", platform = "darwin" }' '{ version = "*", platform = "darwin" }'

Overwriting: https://github.com/goauthentik/authentik/blob/643c1f5bbf680e9faf724164d374360eec87d65e/pyproject.toml#L120

As the [provided lxml dependency](https://github.com/NixOS/nixpkgs/pull/305559/files#diff-86ee644112e0a99ea60652145645806d8f97705e8cbc492a64b7f06e25640c1fR200) is 5.1.0.

Otherwise got:
```
┃        > Checking runtime dependencies for authentik-2024.2.2-py3-none-any.whl
┃        >   - lxml==5.0.0 not satisfied by version 5.1.0
```
