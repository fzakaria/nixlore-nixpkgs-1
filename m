From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.{webassets, flask-assets}: remove nose; modernize
Date: Mon, 14 Oct 2024 23:23:24 +0000
Message-ID: <348621.rc1800225692@nixpkgs.nixlore.dev>
In-Reply-To: <348621.patch.3a2ef163205a@nixpkgs.nixlore.dev>
References: <348621@nixpkgs.nixlore.dev> <348621.patch.3a2ef163205a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348621#discussion_r1800225692
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -21,6 +21,12 @@ buildPythonPackage rec {
>      hash = "sha256-8RDMz9SfBoUe7LQ9/atsZlJ/2uwLUb0hZxeYdsUOGpU=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace tests/test_webassets_filter.py \
> +      --replace-fail "class PyTestTemp" "class _Temp" \
> +      --replace-fail "PyTestTemp" "Temp"
> +  '';

Do you know what’s going on here? Was it broken already or do the changes in this PR somehow make this necessary?
