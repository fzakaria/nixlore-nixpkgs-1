From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Tue, 03 Sep 2024 18:32:02 +0000
Message-ID: <338373.rc1742500604@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1740945349@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1740945349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1742500604
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +let
> +  pname = "passhole";
> +  version = "1.10.0";
> +
> +  pykeepass-cache = python3.pkgs.buildPythonPackage {
> +    pname = "pykeepass-cache";
> +    version = "2.0.3";
> +    src = fetchurl {

`passhole` depends on `pykeepass-cache`, which isn't available in nixpkgs python packages, so I had to build it from Pypi (https://pypi.org/project/pykeepass-cache/). I was fetching the tarball using fetchurl earlier because `fetchPypi` didn't work for me for some reason (might have been due to some hash troubles); however I managed to get it working with `fetchPypi` in my most recent commit (02ef20b162a1940641bc68fe8878eb5517691e62).
