From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key-rack: init at 0.4.0
Date: Sat, 06 Jul 2024 10:32:01 +0000
Message-ID: <321743.rc1667345807@nixpkgs.nixlore.dev>
In-Reply-To: <321743.patch.94b35a21e342@nixpkgs.nixlore.dev>
References: <321743@nixpkgs.nixlore.dev> <321743.patch.94b35a21e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321743#discussion_r1667345807
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key-rack/package.nix b/pkgs/by-name/ke/key-rack/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    patchShebangs {,.}*
> +  '';
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;

```suggestion
    inherit (finalAttrs) pname version src;
```

Just learned that, looks not bad
