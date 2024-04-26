From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:30:48 +0000
Message-ID: <301354.rc1581587865@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581559744@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581559744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581587865
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/package.nix b/pkgs/by-name/li/libiconv-darwin/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # Tests have to be run in `installCheckPhase` because libiconv expects to `dlopen`
> +  # modules from `$out/lib/i81n`.
> +  nativeInstallCheckInputs = [ pkg-config ];
> +  installCheckInputs = [ atf ];
> +
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  # Can’t use `mesonCheckPhase` because it runs the wrong hooks for `installCheckPhase`.

It runs `pre/postCheckHook` instead of `pre/postInstallCheckHook`.
