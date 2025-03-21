From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Fri, 21 Mar 2025 20:28:30 +0000
Message-ID: <391734.rc2008293444@nixpkgs.nixlore.dev>
In-Reply-To: <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev> <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#discussion_r2008293444
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -72,7 +62,10 @@ buildPythonPackage rec {
>      # -mcpu, breaking linux build as follows:
>      #
>      # cc1: error: unknown value ‘native+nodotprod+noi8mm+nosve’ for ‘-mcpu’
> -    [ "-DGGML_NATIVE=off" ]
> +    [
> +      "-DGGML_NATIVE=off"
> +      "-DGGML_BUILD_NUMBER=1"

If you `deepClone` then the version will actually be extracted from the (submodule) git revision; and then you don't need to override it with the variable here. These two are mutually exclusive.
