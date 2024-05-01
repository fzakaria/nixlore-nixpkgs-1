From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Wed, 01 May 2024 10:14:59 +0000
Message-ID: <307838.rc1586133452@nixpkgs.nixlore.dev>
In-Reply-To: <307838.patch.b4fbf5f8277e@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev> <307838.patch.b4fbf5f8277e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#discussion_r1586133452
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt-2-simple/default.nix b/pkgs/development/python-modules/gpt-2-simple/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ regex requests tqdm numpy toposort tensorflow ];
>  
> -  dontCheck = true; # no tests in upstream
> +  doCheck = false; # no tests in upstream;

A testing hook is automatically added when using the legacy `format = "setuptools"` way of packaging python packages. You can set `pyproject = true` instead of setting `format` and add `setuptools` to `nativeBuildInputs` (or `build-system`). This will use the `pypa` builder, which is the recommended way of doing this now.

If you do this, no disabling is needed, because we won't be including any test hooks, unlike when setting `format`
