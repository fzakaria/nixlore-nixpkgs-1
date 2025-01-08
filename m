From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 20:36:18 +0000
Message-ID: <372184.rc1907837573@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1907837573
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,47 @@
> [...]
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    SDL2
> +  ];
>  
> -  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux [ autoPatchelfHook ];

You should either use `lib.optionals` here or drop the brackets:

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```

See:
- [lib.optional - Nix function reference](https://noogle.dev/f/lib/optional)
- [lib.optionals - Nix function reference](https://noogle.dev/f/lib/optionals)
