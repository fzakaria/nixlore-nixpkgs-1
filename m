From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: add openssl dependency to libida64
Date: Sat, 03 Aug 2024 15:05:17 +0000
Message-ID: <331654.rc1702803491@nixpkgs.nixlore.dev>
In-Reply-To: <331654.patch.072406a37f41@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev> <331654.patch.072406a37f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654#discussion_r1702803491
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -117,6 +117,7 @@ stdenv.mkDerivation rec {
>  
>      for bb in ida64 assistant; do
>        wrapProgram $IDADIR/$bb \
> +        --prefix LD_LIBRARY_PATH : ${lib.getLib openssl}/lib \

```suggestion
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl ]} \
```
