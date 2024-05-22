From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 13:13:46 +0000
Message-ID: <312268.rc1609930944@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609463577@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609463577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609930944
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -177,7 +177,21 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = config.fonts.packages;
> +    programs.steam.extraPackages = config.fonts.packages ++ (

`libkrb5` and `keyutils` are the only packages needed here, btw.

without `libkrb5`:
```
wlserver: [xwayland/server.c:107] Starting Xwayland on :1
ERROR: ld.so: object '/home/jelly3781/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Xwayland: symbol lookup error: /nix/store/pjmhai9as695ph4ykrx6990pj7xwhpyx-libkrb5-1.21.2/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
wlserver: [xwayland/server.c:269] Xwayland startup failed, not setting up xwm
```
with `libkrb5` but without `keyutils`:
```
wlserver: [xwayland/server.c:107] Starting Xwayland on :1
ERROR: ld.so: object '/home/jelly3781/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Xwayland: /home/jelly3781/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libkeyutils.so.1: version `KEYUTILS_1.5' not found (required by /lib64/libkrb5.so.3)
wlserver: [xwayland/server.c:269] Xwayland startup failed, not setting up xwm
```
