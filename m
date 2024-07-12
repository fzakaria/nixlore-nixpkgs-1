From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 03:08:01 +0000
Message-ID: <326406.rc1675053726@nixpkgs.nixlore.dev>
In-Reply-To: <326406.patch.e125b70c8b6b@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.patch.e125b70c8b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675053726
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -263,6 +263,11 @@ in rec {
>          ln -s libsandbox.1.tbd $out/lib/libsandbox.tbd
>        '';
>      };
> +
> +    simd = stdenv.mkDerivation {

```suggestion
    simd = stdenvNoCC.mkDerivation {
```
