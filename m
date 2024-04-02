From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Tue, 02 Apr 2024 00:19:29 +0000
Message-ID: <300402.rc1546993345@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1546993345
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
> @@ -30,16 +38,19 @@ forcecopy_path() {
> [...]
> -for i in data/init/* data/!(init|index|announcement) raw; do
> -  update_path "$i"
> +for path in libfmod_plugin.so libsdl_mixer_plugin.so data/init/* data/!(init|index|announcement) raw libs dwarfort; do
> +  if [ -e "$path" ]; then
> +    update_path "$path"
> +  else
> +    cleanup_path "$path"
> +  fi

```
error: builder for '/nix/store/1hzq17s5wqdr843iwbpn861ndfvq48h9-dwarf-fortress-config.drv' failed with exit code 1;
       last 1 log lines:
       > cp: cannot stat '/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/init.txt': No such file or directory
       For full logs, run 'nix log /nix/store/1hzq17s5wqdr843iwbpn861ndfvq48h9-dwarf-fortress-config.drv'.
error: 1 dependencies of derivation '/nix/store/nv9zlhlk5n30mnbrpaysy4jymj3y6p3k-dwarf-fortress-env-50.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4hi7q2aicspyhyzm7pigd8yypgfzw8jb-dwarf-fortress-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vx7mzqh435j9sfk583l45xkm7ybfr82w-dwarf-fortress-50.12.drv' failed to build
```
