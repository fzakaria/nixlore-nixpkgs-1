From: "jbrocher" <jbrocher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mistralai: init at 1.7.0
Date: Sun, 18 May 2025 08:45:53 +0000
Message-ID: <407954.rc2094437103@nixpkgs.nixlore.dev>
In-Reply-To: <407954.rc2094196972@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev> <407954.rc2094196972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954#discussion_r2094437103
X-GitHub-Login: jbrocher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +}:
> +buildPythonPackage rec {
> +  pname = "mistralai";
> +  version = "1.7.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Simple ignorance, I thought, fetchPypi was idiomatic. I initially missed the section in the docs that states the fetchPypi is a fallback : )

I switched to fetchFromGithub. the `pytproject.toml` declares `README-PYPI.md` which is not present in the source. I used a hook to rename the README.md like so 

```python


  # pyproject.toml assumes README-PYPI.md is present
  preBuild = ''
    cp README.md README-PYPI.md
  '';


```

Let me know it this approach is correct, I'm not sure if that's the correct hook to use :)
