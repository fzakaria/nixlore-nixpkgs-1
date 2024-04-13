From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Sat, 13 Apr 2024 20:57:15 +0000
Message-ID: <303276.rc1564251932@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1564251932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -21,17 +28,39 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # Not used:
> +  #
> +  #   -DHAVE_LINUXGPIO=ON    because it's incompatible with libgpiod 2.x
> +  #
> +  cmakeFlags = [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" "-DHAVE_PARPORT=ON" ]
> +    ++ lib.optionals docSupport [ "-DBUILD_DOC=ON" ];

```suggestion
  # Not used:
  #   -DHAVE_LINUXGPIO=ON    because it's incompatible with libgpiod 2.x
  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" "-DHAVE_PARPORT=ON" ]
    ++ lib.optionals docSupport [ "-DBUILD_DOC=ON" ];
```
