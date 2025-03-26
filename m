From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chalk: init at 1.29.4
Date: Wed, 26 Mar 2025 22:43:55 +0000
Message-ID: <393146.rc2015090666@nixpkgs.nixlore.dev>
In-Reply-To: <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
References: <393146@nixpkgs.nixlore.dev> <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393146#discussion_r2015090666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chalk/package.nix b/pkgs/by-name/ch/chalk/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp $src $out/bin/chalk
> +    chmod +x $out/bin/chalk

```suggestion
    install -Dm 555 $src $out/bin/chalk
```
