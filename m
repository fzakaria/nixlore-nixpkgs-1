From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galaxis: 1.10 -> 1.11
Date: Mon, 04 Mar 2024 07:48:39 +0000
Message-ID: <292924.rc1510709278@nixpkgs.nixlore.dev>
In-Reply-To: <292924.patch.a9909db7515d@nixpkgs.nixlore.dev>
References: <292924@nixpkgs.nixlore.dev> <292924.patch.a9909db7515d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292924#discussion_r1510709278
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxis/package.nix b/pkgs/by-name/ga/galaxis/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # This is better than sed-patch the Makefile
> +  installPhase = ''
> +    runHook Install
> +    mkdir -p $out/bin $man/share/man/man6
> +    install -Dm755 galaxis -t $out/bin/
> +    install -Dm644 galaxis.6 -t $man/share/man/man6
> +    runHook Install

```suggestion
    runHook postInstall
```
