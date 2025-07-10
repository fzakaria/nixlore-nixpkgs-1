From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: 0.20.3 -> 0.21.0
Date: Thu, 10 Jul 2025 12:44:24 +0000
Message-ID: <416446.rc2197636298@nixpkgs.nixlore.dev>
In-Reply-To: <416446.rc2182605494@nixpkgs.nixlore.dev>
References: <416446@nixpkgs.nixlore.dev> <416446.rc2182605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416446#discussion_r2197636298
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -47,6 +49,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> +    setuptools

If it indeed imports `pkg_resources` then it should be in `dependencies`, that's right. I think our `pythonImportsCheckHook` fails to catch this, because setuptools is present in PYTHONPATH during build and gone afterwards.
Should we have a separate test that imports packages after the build instead of or in addition to `pythonImportsCheckHook`?..
I'll move `setuptools` back into `dependencies`.
