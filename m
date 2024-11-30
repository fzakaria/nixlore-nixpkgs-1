From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: define DEFAULT_LOADABLE_BUILTINS_PATH for non-FHS builds
Date: Sat, 30 Nov 2024 19:34:48 +0000
Message-ID: <290165.rc1864454070@nixpkgs.nixlore.dev>
In-Reply-To: <290165.patch.4eb10206503e@nixpkgs.nixlore.dev>
References: <290165@nixpkgs.nixlore.dev> <290165.patch.4eb10206503e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290165#discussion_r1864454070
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
>    '' + lib.optionalString (!forFHSEnv) ''
>      -DDEFAULT_PATH_VALUE="/no-such-path"
>      -DSTANDARD_UTILS_PATH="/no-such-path"
> +    -DDEFAULT_LOADABLE_BUILTINS_PATH="$out/lib/bash:."

```suggestion
    -DDEFAULT_LOADABLE_BUILTINS_PATH="${placeholder "out"}/lib/bash:."
```
