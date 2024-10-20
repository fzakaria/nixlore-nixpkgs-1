From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 10:33:08 +0000
Message-ID: <342365.rc1807765994@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807765994
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +    buildFlags = "NDEBUG=1";
> +    makeFlags = "-C source/Irrlicht";
> +
> +    installPhase = ''
> +      mkdir -p $out/{bin,include}
> +      cp lib/Linux/libIrrlicht.a $out/bin
> +      cp -r include/* $out/include
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall

      mkdir -p $out/{bin,include}
      cp lib/Linux/libIrrlicht.a $out/bin
      cp -r include/* $out/include

      runHook postInstall
    '';
```
