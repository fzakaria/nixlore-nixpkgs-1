From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multitail: 7.1.3 -> 7.1.5
Date: Tue, 29 Oct 2024 10:41:42 +0000
Message-ID: <350872.rc1820554482@nixpkgs.nixlore.dev>
In-Reply-To: <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
References: <350872@nixpkgs.nixlore.dev> <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350872#discussion_r1820554482
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
> @@ -1,23 +1,22 @@
> [...]
>    nativeBuildInputs = [ pkg-config cmake ];
>  
>    buildInputs = [ ncurses ];
>  
>    installPhase = ''
> -    mkdir -p $out/bin
> -    cp bin/multitail $out/bin
> +    install -Dm755 multitail -t $out/bin/

Sorry, didn't see it
```suggestion
    runHook preInstall

    install -Dm755 multitail -t $out/bin/

    runHook postInstall
```
