From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: apply review comments from maltego init PR
Date: Thu, 25 Apr 2024 06:22:09 +0000
Message-ID: <278604.rc1578931168@nixpkgs.nixlore.dev>
In-Reply-To: <278604.patch.f044a8cde2d5@nixpkgs.nixlore.dev>
References: <278604@nixpkgs.nixlore.dev> <278604.patch.f044a8cde2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278604#discussion_r1578931168
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -20,16 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    postPatch = ''
> -      substituteInPlace bin/maltego \
> -            --replace /usr/bin/awk ${lib.getExe gawk}
> +    substituteInPlace bin/maltego \
> +      --replace /usr/bin/awk ${lib.getExe gawk}

```suggestion
      --replace-fail /usr/bin/awk ${lib.getExe gawk}
```
