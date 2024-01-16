From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.yaspin: fix build, minor cleanup, python311Packages.termcolor: update meta
Date: Tue, 16 Jan 2024 22:06:34 +0000
Message-ID: <281299.rc1454113641@nixpkgs.nixlore.dev>
In-Reply-To: <281299.rc1453980246@nixpkgs.nixlore.dev>
References: <281299@nixpkgs.nixlore.dev> <281299.rc1453980246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281299#discussion_r1454113641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
> @@ -30,14 +31,16 @@ buildPythonPackage rec {
> [...]
> -    # https://github.com/pavdmyt/yaspin/pull/212
> -    substituteInPlace pyproject.toml \
> -      --replace 'termcolor-whl = "1.1.2"' 'termcolor = "*"'
> -  '';
> +  disabledTestPaths = [
> +    # AssertionError: assert False
> +    #  +  where False = <built-in method startswith of str object at 0x7ffff3f0b330>('\r\x1b')
> +    #  +    where <built-in method startswith of str object at 0x7ffff3f0b330> = '\r/ '.startswith

No need to do that, I figured it out on my own. We are using the dumb TERM in the builder and termcolor deactivates colored output with that. \x1b is \033 which is the standard unix color escape code used in colors.
