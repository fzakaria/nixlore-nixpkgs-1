From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Sat, 20 Jul 2024 21:24:44 +0000
Message-ID: <328711.rc1685537766@nixpkgs.nixlore.dev>
In-Reply-To: <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev> <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#discussion_r1685537766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -18,6 +18,26 @@
> [...]
> +      argv[0] = argv0;
> +      execvp(argv0, argv);
> +      fprintf(stderr, "python3: %s: %s\n", argv0, strerror(errno));
> +      return 1;
> +    }
> +  '';
>  in
>  python3.pkgs.buildPythonApplication rec {

We need to verify if it can be replaced by 
```suggestion
python3Packages.buildPythonApplication rec {
```
