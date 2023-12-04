From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Mon, 04 Dec 2023 08:43:52 +0000
Message-ID: <270975.rc1413537749@nixpkgs.nixlore.dev>
In-Reply-To: <270975.rc1413227936@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev> <270975.rc1413227936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#discussion_r1413537749
X-GitHub-Login: veehaitch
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

Done!
