From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:23:20 +0000
Message-ID: <342138.rc1912551708@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912551708
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -103,9 +113,66 @@ let
> [...]
> +            # Function to generate variable assignments for the secrets
> +            generateSecretVars = paths:
> +              concatStringsSep "\n" (map (path:
> +                let
> +                  varName = "secret_${builtins.hashString "sha256" path}";
> +                in
> +                  ''
> +                    if [ ! -r ${path} ]; then

Couldn't `path` have spaces in it?

```bash
$ test -r /foo bar
test: too many arguments

$ test -r "/foo bar"
```

Quotes seem necessary to me:

```suggestion
                    if [ ! -r "${path}" ]; then
```
