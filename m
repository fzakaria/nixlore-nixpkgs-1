From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Tue, 01 Jul 2025 21:50:13 +0000
Message-ID: <421305.rc2178598730@nixpkgs.nixlore.dev>
In-Reply-To: <421305.rc2175681299@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.rc2175681299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r2178598730
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  callPackage,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "aclpubcheck";
> +  version = "0.2.0-unstable-2025-05-16";
> +  pyproject = true;

From https://github.com/NixOS/nixpkgs/blob/a8118ec2a5cfbb5b8a5223646408d9e27771473a/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters:
`pyproject`: Whether the pyproject format should be used. As all other formats are deprecated, you are recommended to set this to `true`. When you do so, `pypaBuildHook` will be used, and you can add the required build dependencies from `build-system.requires` to `build-system`. Note that the pyproject format falls back to using `setuptools`, so you can use `pyproject = true` even if the package only has a `setup.py`. When set to `false`, you can use the existing [hooks](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#setup-hooks) or provide your own logic to build the package. This can be useful for packages that don't support the pyproject format. When unset, the legacy `setuptools` hooks are used for backwards compatibility.
