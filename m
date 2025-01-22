From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 13:21:20 +0000
Message-ID: <375175.rc1925312424@nixpkgs.nixlore.dev>
In-Reply-To: <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1925312424
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,48 +15,78 @@
> [...]
> +    '';
>  
>    cmakeFlags = [
> -    "-DWARNINGS_AS_ERRORS=OFF"
>      "-DWITH_PYTHON_BINDINGS=${if pythonSupport then "ON" else "OFF"}"
> -    "-DTARGET_WEBASSEMBLY=OFF"
> +    "-DWITH_TESTS=${if doCheck then "ON" else "OFF"}"
> +    "-DWITH_TUTORIALS=${if doCheck then "ON" else "OFF"}"

```suggestion
    (lib.cmakeBool "WITH_TESTS" doCheck)
    (lib.cmakeBool "WITH_TUTORIALS" doCheck)
```
It is easy to use `lib.cmakeBool` here.
