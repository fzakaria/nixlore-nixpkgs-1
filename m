From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 17 Dec 2023 12:35:55 +0000
Message-ID: <271885.rc1429147035@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1429147035
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    substituteInPlace lifecycle/ak \
> +      --replace 'printf' '>&2 printf' \
> +      --replace '> /dev/stderr' ""
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r lifecycle/* $out/bin/

It seems the following files are not wrapped nor are their shebang patched.

* results/authentik/bin/migrate.py
* results/authentik/bin/wait_for_db.py

Should they even be in `bin`? Their names are pretty generic.
