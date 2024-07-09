From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Tue, 09 Jul 2024 23:17:30 +0000
Message-ID: <325630.rc1671344572@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1669276297@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1669276297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1671344572
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      libsvm
> +      libgeotiff
> +      muparser
> +      muparserx
> +      opencv
> +      perl
> +      python3
> +      python3.pkgs.numpy

@jackyliu16 Thanks. 

I have added `extraPythonPackages` option and then similar to what you suggested.  Do you think is this fine ?

example:
```
    pythonInputs = with python3.pkgs; [
      numpy
    ] ++ (extraPythonPackages python3.pkgs);
```
