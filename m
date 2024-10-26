From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rling: init at unstable-2023-09-02
Date: Sat, 26 Oct 2024 04:19:28 +0000
Message-ID: <280787.rc1817683120@nixpkgs.nixlore.dev>
In-Reply-To: <280787.r2397046303@nixpkgs.nixlore.dev>
References: <280787@nixpkgs.nixlore.dev> <280787.r2397046303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280787#discussion_r1817683120
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rling/package.nix b/pkgs/by-name/rl/rling/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +    gcc -o dedupe dedupe.c -I${judy}/include -L${judy}/lib -lJudy
> +    gcc -o getpass getpass.c
> +    gcc -o rehex rehex.c
> +    gcc -o splitlen splitlen.c
> +  '';

Upstream provides a Makefile. Since the default behavior of `buildPhase` is to invoke `make`, and to make the package more resilient to upstream changes, let's avoid redefining the commands here.

```suggestion
  makeFlags = [
    "COPTS+='-I${judy}/include -L${judy}/lib'"
  ];
```
