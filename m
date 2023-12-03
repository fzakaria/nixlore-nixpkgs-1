From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Sun, 03 Dec 2023 22:53:53 +0000
Message-ID: <270975.rc1413227936@nixpkgs.nixlore.dev>
In-Reply-To: <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev> <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#discussion_r1413227936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -87,8 +91,15 @@ stdenv.mkDerivation rec {
> [...]
>      "--disable-nls"
> +    "--enable-static-link"
>    ];
>  
> +  # The configure script option for static linking is called `--enable-static-link`,
> +  # not `--enable-static`. As the latter is a substring of the former, the stdenv
> +  # setup assumes the configure script has a `--enable-static` option. We pass the
> +  # `--enable-static-link` option as a `configureFlags` if we build statically.

```suggestion
  # The configure script option for static linking is called `--enable-static-link`, not `--enable-static`.
  # As the latter is a substring of the former, the stdenv setup assumes the configure script has a `--enable-static` option.
  # We pass the `--enable-static-link` option as a `configureFlags` if we build statically.
```
way easier to read
