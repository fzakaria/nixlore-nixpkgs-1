From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsbabel: 1.8.0 -> 1.10.0
Date: Tue, 30 Jul 2024 17:37:48 +0000
Message-ID: <330900.rc1697340554@nixpkgs.nixlore.dev>
In-Reply-To: <330900.patch.1142fbb65841@nixpkgs.nixlore.dev>
References: <330900@nixpkgs.nixlore.dev> <330900.patch.1142fbb65841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330900#discussion_r1697340554
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
> @@ -1,96 +1,106 @@
> [...]
>  
>    # Floating point behavior on i686 causes nmea.test failures. Preventing
>    # extended precision fixes this problem.
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isi686 "-ffloat-store";
>  
> -  doCheck = true;
> +  # FIXME fails due to timezone issues
> +  doCheck = false;

What's issue with check? It seems OK on darwin at least.
