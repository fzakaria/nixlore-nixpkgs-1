From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Fri, 16 May 2025 10:46:02 +0000
Message-ID: <369540.rc2092813983@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.b21dd81c5a26@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.b21dd81c5a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2092813983
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
> @@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optionals mbedtlsSupport [ mbedtls ];
>  
>    cmakeFlags =
> -    [ "-G Ninja" ]
> +    [
> +      "-G Ninja"
> +      "-DBUILD_SHARED_LIBS=ON"

```suggestion
      (lib.cmakeBool "BUILD_SHARED_LIBS" !stdenv.hostPlatform.isStatic)
```
Also, sorry to do this but I just realized this is *probably* more correct? I see both used frequently: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+BUILD_SHARED_LIBS&type=code
