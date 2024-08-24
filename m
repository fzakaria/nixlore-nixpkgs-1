From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:34:15 +0000
Message-ID: <336899.rc1729667265@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.79ffa9e18d2f@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.79ffa9e18d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729667265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyse-python/default.nix b/pkgs/development/python-modules/spyse-python/default.nix
> @@ -36,16 +36,16 @@ buildPythonPackage rec {
> [...]
> -      --replace "responses~=0.13.3" "responses>=0.13.3" \
> -      --replace "limiter~=0.1.2" "limiter>=0.1.2" \
> -      --replace "requests~=2.26.0" "requests>=2.26.0"
> +      --replace-fail "'dataclasses~=0.6'," "" \
> +      --replace-fail "dataclasses-json~=0.5.4" "dataclasses-json>=0.5.4" \
> +      --replace-fail "responses~=0.13.3" "responses>=0.13.3" \
> +      --replace-fail "limiter~=0.1.2" "limiter>=0.1.2" \
> +      --replace-fail "requests~=2.26.0" "requests>=2.26.0"

Use `pythonRelaxDeps` and `pythonRemoveDeps`
