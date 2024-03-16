From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.8.0 -> 1.8.1
Date: Sat, 16 Mar 2024 18:52:20 +0000
Message-ID: <296478.rc1527219866@nixpkgs.nixlore.dev>
In-Reply-To: <296478.patch.9f76751752aa@nixpkgs.nixlore.dev>
References: <296478@nixpkgs.nixlore.dev> <296478.patch.9f76751752aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296478#discussion_r1527219866
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -66,24 +74,31 @@ buildPythonPackage rec {
> [...]
> +      "x86_64-darwin"  = "-D_REENTRANT -dynamiclib -lc -o attach_x86_64.dylib";
> +      "i686-darwin"    = "-D_REENTRANT -dynamiclib -lc -o attach_x86.dylib";
> +      "aarch64-darwin" = "-D_REENTRANT -dynamiclib -lc -o attach_arm64.dylib";
>      }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")}
>    )'';
>  
>    nativeCheckInputs = [
> +    ## Used to run the tests:

Sorted to match the order in: https://github.com/microsoft/debugpy/blob/v1.8.1/tests/requirements.txt
