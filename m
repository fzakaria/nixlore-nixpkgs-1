From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaphor: 2.8.2 -> 2.25.1; better-exceptions: init at 0.3.3
Date: Wed, 03 Jul 2024 20:35:53 +0000
Message-ID: <322887.rc1664758286@nixpkgs.nixlore.dev>
In-Reply-To: <322887.patch.b290ac35f46e@nixpkgs.nixlore.dev>
References: <322887@nixpkgs.nixlore.dev> <322887.patch.b290ac35f46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322887#discussion_r1664758286
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "better_exceptions";
> +  version = "0.3.3";
> +
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-5Oa8GERNXwTm6JSxA4Hl6SHT1UQkBBgWLH21fp6zRTs=";

At present, it is not recommended to use sha256 as a parameter for fetcher, but to use the hash of SRI mode as a parameter.

You could use following command to generate SRI hash.
	nix hash to-sri --type sha256 $(nix-prefetch-url <URL>)
```suggestion
    hash = "sha256- ... =";
```
