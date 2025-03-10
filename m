From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tiptapy: init at 0.20.0
Date: Mon, 10 Mar 2025 16:06:19 +0000
Message-ID: <388727.rc1987603411@nixpkgs.nixlore.dev>
In-Reply-To: <388727.patch.48172066346d@nixpkgs.nixlore.dev>
References: <388727@nixpkgs.nixlore.dev> <388727.patch.48172066346d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388727#discussion_r1987603411
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  jinja2,
> +  pytest,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tiptapy";
> +  version = "0.20.0";
> +  format = "wheel";

The [python packaging docs](https://nixos.org/manual/nixpkgs/stable/#python) have to say this:

> `pyproject`: Whether the pyproject format should be used. **As all other formats are deprecated**, you are recommended to set this to true. [...] Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. [...]

Thus, I assume we should use this here.

```suggestion

  pyproject = true;
```
