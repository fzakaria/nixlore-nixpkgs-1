From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: fix clang build failure
Date: Wed, 25 Dec 2024 12:14:44 +0000
Message-ID: <368102.rc1897343366@nixpkgs.nixlore.dev>
In-Reply-To: <368102.rc1897336804@nixpkgs.nixlore.dev>
References: <368102@nixpkgs.nixlore.dev> <368102.rc1897336804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368102#discussion_r1897343366
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -46,12 +50,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  buildInputs =
> +    [ libffi ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      apple-sdk_11
> +      # V8 supports 10.15+; binary references `aligned_alloc` directly
> +      (darwinMinVersionHook "10.15")
> +    ];

I can remove the SDK package, but I'm not sure about the min version hook (I'm not sure I fully understand the implications of the deployment target setting).

I looked it up in the stdenv docs, and it says the following:

> On macOS, the `darwinMinVersion` and `darwinSdkVersion` are always the same, and are currently set to 11.3.

So removing the hook would _increase_ the minimum supported version to 11.3, right? To the nixpkgs-wide default min macOS support version.
