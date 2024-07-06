From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Sat, 06 Jul 2024 15:56:09 +0000
Message-ID: <323958.rc1667386145@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1667386145
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +if stdenv.isDarwin then
> +  stdenv.mkDerivation
> +  {
> +    inherit pname version src meta;
> +
> +    sourceRoot = ".";
> +
> +    nativeBuildInputs = with pkgs; [ undmg ];

This should specify `undmg` as an input and let this be just

```suggestion
    nativeBuildInputs = [ undmg ];
```

Otherwise, overrides may not work as expected.
