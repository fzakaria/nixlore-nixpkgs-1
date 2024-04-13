From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Sat, 13 Apr 2024 20:57:02 +0000
Message-ID: <303276.rc1564251813@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1564251813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -21,17 +28,39 @@ stdenv.mkDerivation rec {
> [...]
> +  cmakeFlags = [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" "-DHAVE_PARPORT=ON" ]
> +    ++ lib.optionals docSupport [ "-DBUILD_DOC=ON" ];
> +
>    # dvips output references texlive in comments, resulting in a huge closure
>    postInstall = lib.optionalString docSupport ''
> -    rm $out/share/doc/${pname}/*.ps
> +    rm $out/share/doc/${finalAttrs.pname}/*.ps

```suggestion
    rm $out/share/doc/avrdude/*.ps
```
if we append something to pname then this location should stay the same
