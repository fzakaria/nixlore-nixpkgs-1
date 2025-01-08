From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 20:49:32 +0000
Message-ID: <372184.rc1907850665@nixpkgs.nixlore.dev>
In-Reply-To: <372184.rc1907831714@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.rc1907831714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1907850665
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,47 @@
> [...]
>    postPatch = ''
>      patchShebangs scripts/update-readme-help.sh
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    SDL2

We can add them just for Linux if it works fine for Darwin:

```nix
buildInputs =
  [
    (lib.getLib stdenv.cc.cc)
    SDL2
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    libuv
    lz4
  ];
```
