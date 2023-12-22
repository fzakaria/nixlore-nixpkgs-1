From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownx: init at 4.0.7
Date: Fri, 22 Dec 2023 12:09:41 +0000
Message-ID: <275915.rc1435004167@nixpkgs.nixlore.dev>
In-Reply-To: <275915.rc1434982373@nixpkgs.nixlore.dev>
References: <275915@nixpkgs.nixlore.dev> <275915.rc1434982373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275915#discussion_r1435004167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, python
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-markdownx";
> +  version = "4.0.7";
> +  format = "setuptools";

see
> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py.

We are in the process of changing the python build method on nixpkgs to a modern one.
The reason for using pyproject even if there is only setup.py is to make the migration easier.
