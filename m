From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 13:23:47 +0000
Message-ID: <320502.rc1661049466@nixpkgs.nixlore.dev>
In-Reply-To: <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661049466
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,40 +1,54 @@
> [...]
> -  env.CXXFLAGS = toString [
> -    # GCC 13: error: 'uint32_t' does not name a type
> -    "-include cstdint"
> +  patches = [
> +    (fetchpatch {
> +      name = "copytree.patch";
> +      url = "https://github.com/ablab/spades/pull/1314/commits/af9feaf4cc7cbd9102362309f582e8645c471e02.patch";
> +      sha256 = "sha256-tkT7hb0TqsbLkcTs9u43nzvV8bVdh3G9VKYqFFLrQv8=";

```suggestion
      hash = "sha256-tkT7hb0TqsbLkcTs9u43nzvV8bVdh3G9VKYqFFLrQv8=";
```
Prefer `hash` over `sha256`.
