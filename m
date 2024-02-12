From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 12 Feb 2024 09:36:22 +0000
Message-ID: <285338.rc1485925157@nixpkgs.nixlore.dev>
In-Reply-To: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1485925157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +python3Packages.buildPythonPackage {
> +  inherit pname version src;
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    packaging
> +    regex
> +    requests
> +    setuptools

setuptools is only used at buildtime, so it shouldn't be a runtime dependency.

https://github.com/search?q=repo%3Apaulgazz%2Fkmax%20setuptools&type=code

So it should be moved to nativeBuildInputs and probably `pyproject = true` be set
