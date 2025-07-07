From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exomizer: init at 3.1.2
Date: Mon, 07 Jul 2025 16:00:00 +0000
Message-ID: <423236.rc2190481014@nixpkgs.nixlore.dev>
In-Reply-To: <423236.patch.f6bb38a66fdd@nixpkgs.nixlore.dev>
References: <423236@nixpkgs.nixlore.dev> <423236.patch.f6bb38a66fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423236#discussion_r2190481014
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exomizer/package.nix b/pkgs/by-name/ex/exomizer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp {exomizer,exobasic} $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D exomizer exobasic -t $out/bin
    runHook postInstall
  '';
```
1. Phases must remain adjustable
2. `install` takes a bit less space (also by default makes the resulting file executable, unless -mOOO is supplied)
