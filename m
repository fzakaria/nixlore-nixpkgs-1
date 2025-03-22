From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 13:24:03 +0000
Message-ID: <389975.rc2008771818@nixpkgs.nixlore.dev>
In-Reply-To: <389975.rc2008741319@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.rc2008741319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008771818
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.unittestCheckHook

Understood. I switched to pytest as you requested, with the caveat that if tests should fail at some point in the future, that constitutes what Douglas Adams classifies as Somebody Else's Problem. Others may prefer pytest, but I am planning to stick with Python's internal `unittest` framework for this package's upstream development. This is not meant to cause a fuzz, just for clarification.
