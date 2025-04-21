From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbqn: 0.8.0 -> 0.9.0
Date: Mon, 21 Apr 2025 22:04:24 +0000
Message-ID: <393072.rc2053047379@nixpkgs.nixlore.dev>
In-Reply-To: <393072.patch.f28473149655@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev> <393072.patch.f28473149655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072#discussion_r2053047379
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbqn/package.nix b/pkgs/by-name/cb/cbqn/package.nix
> @@ -75,7 +80,7 @@ stdenv.mkDerivation {
>    preBuild =
>      ''
>        mkdir -p build/singeliLocal/
> -      cp -r ${sources.singeli.src}/* build/singeliLocal/
> +      cp -r build/singeliSubmodule/* build/singeliLocal/

If you remove the `mkdir` before, it can become

```suggestion
      mv build/singeliSubmodule/ build/singeliLocal
```

Should also work for the other instances of this!
