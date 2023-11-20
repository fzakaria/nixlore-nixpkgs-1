From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Mon, 20 Nov 2023 16:24:37 +0000
Message-ID: <268590.rc1399453762@nixpkgs.nixlore.dev>
In-Reply-To: <268590.rc1399305303@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev> <268590.rc1399305303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#discussion_r1399453762
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -21,6 +21,7 @@ let
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
>          format = "setuptools";
> +        pyproject = null;

> Are you certain we wanna change from setuptools to pyproject?

As stated on the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters):

> pyproject: Whether the pyproject format should be used. When set to true, pypaBuildHook will be used, and you can add the required build dependencies from build-system.requires to nativeBuildInputs. Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py.

And also there is [this comment](https://github.com/NixOS/nixpkgs/pull/254136#discussion_r1320594064):

> by that I mean pypaBuildHook will try to use setuptools even if pyproject.toml doesn't exist, but it still needs to be added to nativeBuildInputs

I know it is confusing, but it seems that is the new approach now.
