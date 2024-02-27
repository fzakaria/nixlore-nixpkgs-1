From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paho-mqtt-c(pp): pass static/shared build to cmake
Date: Tue, 27 Feb 2024 23:23:42 +0000
Message-ID: <291807.rc1505136243@nixpkgs.nixlore.dev>
In-Reply-To: <291807.patch.4d23d9f188ef@nixpkgs.nixlore.dev>
References: <291807@nixpkgs.nixlore.dev> <291807.patch.4d23d9f188ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291807#discussion_r1505136243
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/paho-mqtt-c/default.nix b/pkgs/development/libraries/paho-mqtt-c/default.nix
> @@ -21,7 +21,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ openssl ];
>  
> -  cmakeFlags = [ "-DPAHO_WITH_SSL=TRUE" ];
> +  cmakeFlags = [
> +    (lib.strings.cmakeBool "PAHO_WITH_SSL" true)
> +    (lib.strings.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
> +    (lib.strings.cmakeBool "PAHO_BUILD_SHARED" enableShared)

```suggestion
    (lib.cmakeBool "PAHO_WITH_SSL" true)
    (lib.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
    (lib.cmakeBool "PAHO_BUILD_SHARED" enableShared)
```
See https://github.com/NixOS/nixpkgs/blob/f35896eab21738816b9e374703209d74ca215836/lib/default.nix#L109
