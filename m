From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: Fix build failure
Date: Fri, 17 Jan 2025 21:10:33 +0000
Message-ID: <372437.rc1920771358@nixpkgs.nixlore.dev>
In-Reply-To: <372437.rc1916283690@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev> <372437.rc1916283690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437#discussion_r1920771358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
> @@ -18,7 +19,17 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace test_prctl.py \
> +      --replace-fail \
> +        'sys.version[0:3]' \
> +        '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'

good question 🤔 don't know, ends up in preference I would say
