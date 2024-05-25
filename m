From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sat, 25 May 2024 14:24:39 +0000
Message-ID: <314450.rc1614700362@nixpkgs.nixlore.dev>
In-Reply-To: <314450.rc1614568867@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.rc1614568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1614700362
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/run-env
> +
> +    install -Dm755 koboldcpp.py $out/run-env/koboldcpp-unwrapped
> +    cp *.so $out/run-env

You should use `$out/bin` instead of `$out/run-env` as there is no mention or usage of `run-env` in the manual or anywhere on nixpkgs

All `embd` and `so` files should be in same directory as the wrapped executable
