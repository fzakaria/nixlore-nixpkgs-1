From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Sun, 09 Mar 2025 22:52:47 +0000
Message-ID: <387888.rc1986440832@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986440832
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      lib.maintainers.izelnakri
> +      lib.maintainers.tensor5
> +    ];
> +    mainProgram = "bitbox-bridge";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

I think you can just do the following instead:

```suggestion
    platforms = lib.platforms.linux;
```

Also looks like upstream supports darwin too, so why not add it here?

```suggestion
    platforms = with lib.platforms; darwin ++ linux;
```
