From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lxml-html-clean: skip failing tests; python3Packages.trafilatura: skip failing tests, cleanup; python3Packages.html-sanitizer: skip failing test
Date: Wed, 25 Jun 2025 08:00:03 +0000
Message-ID: <419713.rc2166063031@nixpkgs.nixlore.dev>
In-Reply-To: <419713.patch.600d6be8d990@nixpkgs.nixlore.dev>
References: <419713@nixpkgs.nixlore.dev> <419713.patch.600d6be8d990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419713#discussion_r2166063031
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
> @@ -48,6 +53,13 @@ buildPythonPackage rec {
> [...]
>  
>    disabledTests = [
> +    # TypeError: argument of type 'NoneType' is not iterable
> +    "test_external"
> +    "test_extract"
> +
> +    # AttributeError: 'NoneType' object has no attribute 'find'
> +    "test_table_processing"

Can we report these issues upstream and link to them?
