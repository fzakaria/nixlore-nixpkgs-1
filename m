From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granian: 1.6.0 -> 1.6.1
Date: Sat, 19 Oct 2024 01:14:43 +0000
Message-ID: <348813.rc1807133919@nixpkgs.nixlore.dev>
In-Reply-To: <348813.patch.6d820f61d5ff@nixpkgs.nixlore.dev>
References: <348813@nixpkgs.nixlore.dev> <348813.patch.6d820f61d5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348813#discussion_r1807133919
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
> @@ -8,21 +8,18 @@
> [...]
>      repo = "granian";
>      rev = "v${version}";
> -    hash = "sha256-ZIwZrLl7goweYUj3t5e0yaOqeppFHXvK9PL3chNZZRw=";
> +    hash = "sha256-Cuojg2Ko+KH/279z7HGYEthrMAqLgmnoHGjZ8HL7unw=";
>    };
>  
>    cargoDeps = rustPlatform.importCargoLock {
>      lockFile = ./Cargo.lock;

As there is no git dependecy anymore, Cargo.lock can be dropped.
Related: #327063
```suggestion
  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src;
    name = "${pname}-${version}";
    hash = "sha256-dRBjN0/EmQlGtQ1iGvSPE30KOHVlkWpjpMU2lpIGUdA=";
```
