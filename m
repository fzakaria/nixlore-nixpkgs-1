From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 16:36:17 +0000
Message-ID: <309718.rc1594317162@nixpkgs.nixlore.dev>
In-Reply-To: <309718.patch.11c2265d7e23@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev> <309718.patch.11c2265d7e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#discussion_r1594317162
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  patches = [
> +    ./cdecl-2.5-lex.patch
> +    # when `USE_READLINE` is enabled, this option will not be present
> +    ./test_remove_interactive_line.patch
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace cdecl.c --replace 'getline' 'cdecl_getline'

```suggestion
    substituteInPlace cdecl.c \
      --replace-fail 'getline' 'cdecl_getline'
```
