From: "maxstrid" <maxstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sat, 25 May 2024 13:55:23 +0000
Message-ID: <314450.rc1614683435@nixpkgs.nixlore.dev>
In-Reply-To: <314450.rc1614568867@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.rc1614568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1614683435
X-GitHub-Login: maxstrid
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

The reason I did `run-env` is that koboldcpp needs the koboldcpp_default.so file to be in the same directory.

I wasn't sure if it was proper to leave the shared object file in `bin` so I put them both into a separate directory and put the wrapper in `bin`. But I don't think this is supposed to be the proper solution here.
