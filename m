From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: skip failing tests; python3Packages.trafilatura: skip failing tests, cleanup; python3Packages.html-sanitizer: skip failing test
Date: Wed, 25 Jun 2025 05:07:41 +0000
Message-ID: <419713.rc2165785829@nixpkgs.nixlore.dev>
In-Reply-To: <419713.patch.d9228030170c@nixpkgs.nixlore.dev>
References: <419713@nixpkgs.nixlore.dev> <419713.patch.d9228030170c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419713#discussion_r2165785829
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
> @@ -26,15 +23,31 @@ buildPythonPackage rec {
> [...]
>    dependencies = [ lxml ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
> +  nativeCheckInputs = [
> +    # Tests should be run with unittest, which pytest is not completely compatible with.
> +    # However, only pytest allows us to skip specific tests.
> +    pytestCheckHook
> +  ];

IMO, this would be cleaner as a patch to the original source code to remove/comment out the tests. That way we could keep using the correct test runner.

(I don't feel strongly about this, feel free to ignore this)
