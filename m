From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Wed, 10 Jan 2024 19:29:35 +0000
Message-ID: <280084.rc1447859488@nixpkgs.nixlore.dev>
In-Reply-To: <280084.r1813882316@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.r1813882316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1447859488
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kplex/default.nix b/pkgs/applications/misc/kplex/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp kplex $out/bin
> +  '';

```suggestion
  installPhase = ''
    install -D -m 0555 kplex $out/bin/kplex
  '';
```
we can use install here which makes file permissions a bit more obvious
