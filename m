From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 03:09:19 +0000
Message-ID: <350177.rc1821797920@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1821794025@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1821794025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1821797920
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    mkdir --parents "$out"
> +    cp --recursive * "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \

this may work instead of `postFixup`
```nix
  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib")
    ([ stdenv.cc.libc stdenv.cc.cc ] ++ finalAttrs.buildInputs);
```
