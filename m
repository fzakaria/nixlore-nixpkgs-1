From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Wed, 26 Feb 2025 21:22:30 +0000
Message-ID: <385023.rc1972434134@nixpkgs.nixlore.dev>
In-Reply-To: <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev> <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#discussion_r1972434134
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp vackup $out/bin/vackup
> +    chmod +x $out/bin/vackup

```suggestion
    install -Dm755 vackup "$out/bin/vackup"
```
