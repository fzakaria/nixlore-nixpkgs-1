From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-examples: fix disable failing tests
Date: Sat, 09 Mar 2024 09:37:14 +0000
Message-ID: <293285.rc1518544598@nixpkgs.nixlore.dev>
In-Reply-To: <293285.rc1511518286@nixpkgs.nixlore.dev>
References: <293285@nixpkgs.nixlore.dev> <293285.rc1511518286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293285#discussion_r1518544598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -59,6 +59,10 @@ buildPythonPackage rec {
>      # Test fails with latest ruff v0.1.2
>      # See https://github.com/pydantic/pytest-examples/issues/26
>      "test_ruff_error"
> +    # Tests fails with python3.12 as they use deprecated functions
> +    # Fixed upstream but not packed as a release yet

I assume that using https://github.com/pydantic/pytest-examples/commit/551ba911713c2859caabc91b664723dd6bc800c5 as patch would be enough.

Updating to unstable would also need an adjustment of the version as it would no longer be 0.0.10.
