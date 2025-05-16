From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv #2
Date: Fri, 16 May 2025 16:08:06 +0000
Message-ID: <407301.rc2093324220@nixpkgs.nixlore.dev>
In-Reply-To: <407301.patch.d17c69f30478@nixpkgs.nixlore.dev>
References: <407301@nixpkgs.nixlore.dev> <407301.patch.d17c69f30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407301#discussion_r2093324220
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -91,6 +91,36 @@ with pkgs;
> [...]
> +    in
> +    stdenv.override {
> +      cc = stdenv.cc.override {
> +        coreutils = uutils-coreutils;
> +        inherit bintools;
> +      };
> +
> +      initialPath = (lib.remove coreutils stdenv.initialPath) ++ [ uutils-coreutils ];

```suggestion
      initialPath = (lib.remove buildPackages.coreutils stdenv.initialPath) ++ [ buildPackages.uutils-coreutils ];
```
