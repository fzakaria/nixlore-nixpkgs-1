From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: add test to ensure compatibility with dprint CLI
Date: Thu, 02 Jan 2025 11:18:12 +0000
Message-ID: <370188.rc1900774756@nixpkgs.nixlore.dev>
In-Reply-To: <370188.patch.f152975a338b@nixpkgs.nixlore.dev>
References: <370188@nixpkgs.nixlore.dev> <370188.patch.f152975a338b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370188#discussion_r1900774756
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -26,6 +30,13 @@ let
>          updateScript = ./update-plugins.py;
>          inherit initConfig updateUrl;
>        };
> +      nativeBuildInputs = [ dprint ];
> +      postFetch = ''

If the hash or URL is changed in a plugin, this will work. In other cases, the cache will work.
Should I prefer `testers.invalidateFetcherByDrvHash` for this purpose rather than `postFetch`?
I wish to ensure that the checker will run when running nix-build, such as `versionCheckHook`.
