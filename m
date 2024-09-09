From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gpy: 1.13.1 -> 1.13.2
Date: Mon, 09 Sep 2024 22:55:08 +0000
Message-ID: <340866.rc1751031189@nixpkgs.nixlore.dev>
In-Reply-To: <340866.patch.f4286f85a0c5@nixpkgs.nixlore.dev>
References: <340866@nixpkgs.nixlore.dev> <340866.patch.f4286f85a0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340866#discussion_r1751031189
X-GitHub-Login: bcdarwin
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

Could you change this comment to explain instead what sort of failure results, as done in many Nix packages? Simply saying it's an issue on x64-darwin is fairly obvious given the code, and less helpful for e.g. evaluating the state of a package on a platform.
