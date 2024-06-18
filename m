From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Tue, 18 Jun 2024 16:28:17 +0000
Message-ID: <317781.rc1644755250@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1644755250
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # - `-O` (alias `-O1`) safe optimization
> +  # - `-Qunused-arguments` suppress clang warning
> +  # the default "fortify" hardening sets -O2, -D_FORTIFY_SOURCE=2:
> +  # since librandombytes uses -O1, we disable the fortify hardening, and then manually re-enable -D_FORTIFY_SOURCE.
> +  hardeningDisable = [ "fortify" ];
> +  env.NIX_CFLAGS_COMPILE = toString
> +    (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]
> +      ++ [ "-D_FORTIFY_SOURCE=2" "-O1" ]);

I'm personally not too familiar with c/clang but this sounds sensible.
