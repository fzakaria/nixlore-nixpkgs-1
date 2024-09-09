From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gpy: 1.13.1 -> 1.13.2
Date: Mon, 09 Sep 2024 22:59:39 +0000
Message-ID: <340866.rc1751034437@nixpkgs.nixlore.dev>
In-Reply-To: <340866.rc1751031189@nixpkgs.nixlore.dev>
References: <340866@nixpkgs.nixlore.dev> <340866.rc1751031189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340866#discussion_r1751034437
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -47,6 +51,11 @@ buildPythonPackage rec {
>      done
>    '';
>  
> +  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.hostPlatform.isx86_64) [
> +    # Breaks on Darwin x86_64 only

Thank you. Let me know if this works for you.
