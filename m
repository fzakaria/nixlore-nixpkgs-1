From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sat, 25 May 2024 11:05:14 +0000
Message-ID: <314450.rc1614568867@nixpkgs.nixlore.dev>
In-Reply-To: <314450.patch.55291de14661@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.patch.55291de14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1614568867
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

```suggestion
    mkdir -p "$out/run-env"

    install -Dm755 koboldcpp.py "$out/run-env/koboldcpp-unwrapped"
    cp *.so "$out/run-env"
```

You should move all `*.embd` and `quantize_*` files as well

Edit: Is there some reason to use `run-env` over `bin`? I can't find any other package using `run-env`
