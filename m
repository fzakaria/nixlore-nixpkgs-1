From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paho-mqtt-c(pp): pass static/shared build to cmake
Date: Tue, 27 Feb 2024 23:24:05 +0000
Message-ID: <291807.rc1505136498@nixpkgs.nixlore.dev>
In-Reply-To: <291807.patch.1b92b1a762d4@nixpkgs.nixlore.dev>
References: <291807@nixpkgs.nixlore.dev> <291807.patch.1b92b1a762d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291807#discussion_r1505136498
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/paho-mqtt-cpp/default.nix b/pkgs/development/libraries/paho-mqtt-cpp/default.nix
> @@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ openssl paho-mqtt-c ];
>  
> +  cmakeFlags = [
> +    (lib.strings.cmakeBool "PAHO_WITH_SSL" true)
> +    (lib.strings.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
> +    (lib.strings.cmakeBool "PAHO_BUILD_SHARED" enableShared)

```suggestion
    (lib.cmakeBool "PAHO_WITH_SSL" true)
    (lib.cmakeBool "PAHO_BUILD_STATIC" enableStatic)
    (lib.cmakeBool "PAHO_BUILD_SHARED" enableShared)
```
