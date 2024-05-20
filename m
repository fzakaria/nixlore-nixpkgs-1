From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 10:37:35 +0000
Message-ID: <294504.rc1606578941@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1605799359@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1605799359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1606578941
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -131,62 +163,45 @@ let
> [...]
>              name="$(basename "$i")"
>              ext="${stdenv'.hostPlatform.extensions.sharedLibrary}"
>              if [ -e "$lib/lib/''${name%.a}$ext" ] || [ -e "''${i%.a}$ext" ]; then
>                rm "$i"
>              fi
>            done
>          fi
> +        moveToOutput "lib/*.a" "$dev"

I think some of those static libs are not only required when building fully static, but instead also when building postgres extensions. Namely `libpgcommon_shlib.a`, `libpgport_shlib.a`. In any case: A static library is **always** a build-time dependency only.. because that's the definition of a static library: You are not going to link it at run-time.
