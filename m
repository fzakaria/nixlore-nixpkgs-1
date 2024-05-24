From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nanobind: 1.9.2 -> 2.0.0
Date: Fri, 24 May 2024 21:34:09 +0000
Message-ID: <314119.rc1614047161@nixpkgs.nixlore.dev>
In-Reply-To: <314119.rc1613164460@nixpkgs.nixlore.dev>
References: <314119@nixpkgs.nixlore.dev> <314119.rc1613164460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314119#discussion_r1614047161
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -18,25 +18,26 @@
> [...]
> +    hash = "sha256-yDFrhSIWywWw7ri5aHRPigi9ujDeazpJa4AVrkLx5BI=";
>      fetchSubmodules = true;
>    };
>  
>    disabled = pythonOlder "3.8";
>  
> -  nativeBuildInputs = [
> +  build-system = [

The naming in the "pythonPackages space" was aligned with PEP-517. `build-system` should now contains the actual build system, e. g., `setuptools`, `hatchling`, `poetry-core`, etc.. `nativeBuildInputs`still works, same goes for `propagatedBuildInputs` which was replaced by `dependencies`.
