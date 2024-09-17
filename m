From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 22:06:05 +0000
Message-ID: <342365.rc1764079509@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1763513796@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1763513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764079509
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,264 @@
> [...]
> +        "sound"
> +        "textures"
> +        "WindBot"
> +      ];
> +    in
> +    writeShellScriptBin "EDOPro" ''
> +      set -eu
> +      EDOPRO_DIR="$HOME/.local/share/edopro"

Does the snippet I pointed out to you earlier not work? Here's a test case directly from my shell:

```console
tlater ~ $ echo "${XDG_DATA_HOME:-$HOME/.local/share}/edopro"
/home/tlater/.local/share/edopro
tlater ~ $ export XDG_DATA_HOME=/
tlater ~ $ echo "${XDG_DATA_HOME:-$HOME/.local/share}/edopro"
//edopro
```

Note that bash will automatically collapse double `/`.
