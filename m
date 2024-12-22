From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.47.10 -> 0.55.4
Date: Sun, 22 Dec 2024 03:11:05 +0000
Message-ID: <367077.rc1894748399@nixpkgs.nixlore.dev>
In-Reply-To: <367077.patch.4bb7bc77c98e@nixpkgs.nixlore.dev>
References: <367077@nixpkgs.nixlore.dev> <367077.patch.4bb7bc77c98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367077#discussion_r1894748399
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
> @@ -2,48 +2,44 @@
> [...]
> +    swiftpm
> +  ];
>  
>    installPhase = ''
> -    install -D -m 0555 build/Release/swiftformat $out/bin/swiftformat
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/swiftformat $out/bin/

FWIW, I believe you can do all of this on one line via

```
install -D "$(swiftpmBinPath)/swiftformat" $out/bin/swiftformat
```
