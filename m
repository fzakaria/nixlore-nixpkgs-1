From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Tue, 02 Apr 2024 05:59:14 +0000
Message-ID: <300402.rc1547179686@nixpkgs.nixlore.dev>
In-Reply-To: <300402.rc1546993345@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.rc1546993345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1547179686
X-GitHub-Login: numinit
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

Give it a shot now, I think I reproduced a case similar to yours and was able to fix it.
