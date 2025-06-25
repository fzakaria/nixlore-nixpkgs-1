From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: skip failing tests; python3Packages.trafilatura: skip failing tests, cleanup; python3Packages.html-sanitizer: skip failing test
Date: Wed, 25 Jun 2025 08:00:46 +0000
Message-ID: <419713.rc2166064511@nixpkgs.nixlore.dev>
In-Reply-To: <419713.patch.9789685dae1f@nixpkgs.nixlore.dev>
References: <419713@nixpkgs.nixlore.dev> <419713.patch.9789685dae1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419713#discussion_r2166064511
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
> @@ -40,15 +43,18 @@ buildPythonPackage rec {
>      # Tests are sensitive to output
>      "test_billion_laughs"
>      "test_10_broken_html"
> +
> +    # Mismatch snapshot (AssertionError)
> +    "test_keep_typographic_whitespace"

Same here: can we report this failure upstream and link to it here?
