From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-fingers: 2.1.1 -> 2.2.2
Date: Mon, 09 Sep 2024 18:14:25 +0000
Message-ID: <336863.rc1750719828@nixpkgs.nixlore.dev>
In-Reply-To: <336863.rc1743165921@nixpkgs.nixlore.dev>
References: <336863@nixpkgs.nixlore.dev> <336863.rc1743165921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336863#discussion_r1750719828
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-fingers/default.nix b/pkgs/misc/tmux-plugins/tmux-fingers/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    postInstall = ''
> +      shopt -s dotglob extglob
> +      rm -rv !("tmux-fingers.tmux"|"bin")
> +      shopt -u dotglob extglob
> +    '';
> +
> +    doCheck = false;
> +    doInstallCheck = false;

Thanks, I'm getting the following error with doCheck:

```
@nix { "action": "setPhase", "phase": "checkPhase" }
Unhandled exception: Missing ENV key: "TMUX" (KeyError)
  from /nix/store/1cjf5grfqsjbjvqadsdf8l1nhinj474s-crystal-1.11.2-lib/crystal/env.cr:57:7 in 'fetch'
  from /nix/store/1cjf5grfqsjbjvqadsdf8l1nhinj474s-crystal-1.11.2-lib/crystal/env.cr:22:5 in '[]'
  from src/fingers/dirs.cr:5:15 in '~Fingers::Dirs::TMUX_PID:init'
  from src/fingers/dirs.cr:6:3 in '__crystal_main'
  from /nix/store/1cjf5grfqsjbjvqadsdf8l1nhinj474s-crystal-1.11.2-lib/crystal/crystal/main.cr:129:5 in 'main_user_code'
  from /nix/store/1cjf5grfqsjbjvqadsdf8l1nhinj474s-crystal-1.11.2-lib/crystal/crystal/main.cr:115:7 in 'main'
  from /nix/store/1cjf5grfqsjbjvqadsdf8l1nhinj474s-crystal-1.11.2-lib/crystal/crystal/main.cr:141:3 in 'main'
  from /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libc.so.6 in '??'
  from /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libc.so.6 in '__libc_start_main'
  from /build/source/.crystal/crystal-run-spec.tmp in '_start'
  from ???
```
