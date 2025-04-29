From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 06:25:50 +0000
Message-ID: <388735.rc2065582178@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2063126259@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2063126259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065582178
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "apple";
> +    repo = "ml-cross-entropy";
> +    rev = "24fbe4b5dab9a6c250a014573613c1890190536c"; # no tags
> +    hash = "sha256-BVPon+T7chkpozX/IZU3KZMw1zRzlYVvF/22JWKjT2Y=";
> +  };

There is an issue I would like to discuss regarding this specific package:
- Apple publishes their library on https://github.com/apple/ml-cross-entropy/, with updates last week.
- https://pypi.org/project/cut-cross-entropy/ is published by an employee of Unsloth, not Apple.

The project's README on PyPI recommends installation using `pip install "cut-cross-entropy @ git+https://github.com/apple/ml-cross-entropy.git"`

This dependency is [used by many other projects without Unsloth (GitHub search)](https://github.com/search?q=cut-cross-entropy&type=code).

I would find it mode adequate to fetch the source code from the upstream repository than from an upload on PyPI done by a third party.
