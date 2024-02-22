From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] credo: init at 1.7.4
Date: Thu, 22 Feb 2024 03:48:44 +0000
Message-ID: <290445.rc1498577070@nixpkgs.nixlore.dev>
In-Reply-To: <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev> <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445#discussion_r1498577070
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mix escript.build
> +
> +    mkdir -p $out/bin
> +    mv ./credo $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mix escript.build

    mkdir -p $out/bin
    mv ./credo $out/bin
    runHook postInstall
  '';
```

when overriding phases you must run their hooks manually.
