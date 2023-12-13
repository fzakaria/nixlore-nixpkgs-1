From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Wed, 13 Dec 2023 21:21:47 +0000
Message-ID: <270997.rc1425897852@nixpkgs.nixlore.dev>
In-Reply-To: <270997.rc1425859573@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.rc1425859573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1425897852
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/4.5.2.nix b/pkgs/development/tools/build-managers/scons/4.5.2.nix
> @@ -21,9 +25,13 @@ python3.pkgs.buildPythonApplication {
> [...]
> +    python scripts/scons.py
> +  '';
> +
>    postInstall = ''
> -    mkdir -p "$out/share/man/man1"
> -    mv "$out/"*.1 "$out/share/man/man1/"
> +    mkdir -p "$man/share/man/man1"
> +    mv "$out/"*.1 "$man/share/man/man1/"

I don't believe this is needed.
Also it would duplicate the installed files.
