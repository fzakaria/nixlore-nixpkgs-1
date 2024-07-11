From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Thu, 11 Jul 2024 10:13:52 +0000
Message-ID: <326171.rc1673770251@nixpkgs.nixlore.dev>
In-Reply-To: <326171.patch.4f5c6cc337b3@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.patch.4f5c6cc337b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1673770251
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/suds/default.nix b/pkgs/development/python-modules/suds/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pytestCheckHook,
> +  python311Packages,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "suds";
> +  version = "1.1.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

`format` has been removed from the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters), which now refer to `pyproject = true;`.

Also, add `build-system = [ setuptools ];` if necessary.
