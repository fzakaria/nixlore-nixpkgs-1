From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sun, 29 Sep 2024 00:21:29 +0000
Message-ID: <341219.rc1779822804@nixpkgs.nixlore.dev>
In-Reply-To: <341219.rc1779809607@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.rc1779809607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1779822804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -98,29 +99,30 @@ let
> [...]
> +  # first time we see anything dynamically linked at all.
> +  #
> +  # Also, the real init is placed strategically at /init, so we don't
> +  # have to recompile this every time.
> +  containerInit = runCommandCC "container-init" {
> +    buildInputs = [ stdenv.cc.libc.static or null ];
> +  } ''
> +    $CXX -static -o $out ${./container-init.cc}

```suggestion
    $CXX -static -o $out ${./container-init.cc}
    strip -S $out
```

based on https://github.com/NixOS/nixpkgs/blob/21576aba43e604a95cc45c25248f39f3989ebe36/pkgs/build-support/writers/scripts.nix#L276
