From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Tue, 02 Apr 2024 00:19:57 +0000
Message-ID: <300402.rc1546993532@nixpkgs.nixlore.dev>
In-Reply-To: <300402.rc1546993345@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.rc1546993345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1546993532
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
$ ls /nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/*
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/announcements.txt
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/arena.txt
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/colors.txt
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/d_init_default.txt
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/init_default.txt
/nix/store/np8f97rfbgwg465kpk2277r3azshig18-dwarf-fortress-base-env-50.12/data/init/interface.txt
```
