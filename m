From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 16:43:36 +0000
Message-ID: <355271.rc1838437992@nixpkgs.nixlore.dev>
In-Reply-To: <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1838437992
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
> [...]
> +      myPackage = wrapWithWarn "myPackage has been renamed to my-package" my-package;
> +    }
> +    ```
> +
> +    :::
> +  */
> +  wrapWithWarn =
> +    msg: pkg:

Since package is not as well defined as a derivation is. And you also call it 'The derivation to wrap.' in your docs.
```suggestion
    msg: drv:
```

Or did you really mean package? This includes derivations that are built by `mkDerivation` rather than only `builtins.derivation`
