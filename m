From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: 1.8.1 -> 1.9.0
Date: Tue, 26 Nov 2024 16:19:27 +0000
Message-ID: <358879.rc1858847055@nixpkgs.nixlore.dev>
In-Reply-To: <358879.rc1857980752@nixpkgs.nixlore.dev>
References: <358879@nixpkgs.nixlore.dev> <358879.rc1857980752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358879#discussion_r1858847055
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -26,6 +26,10 @@ rustPlatform.buildRustPackage rec {
>  
>    outputs = [ "out" "nls" ];
>  
> +  preBuild = ''
> +    sed -i 's/dep:comrak/comrak/' core/Cargo.toml
> +  '';
> +

Sure, added a comment. This is the

"""
Looks like cargo-auditable has a problem with the way comrak is defined as a dependency, throwing an error:

```
cargo metadata failure: error: Package `nickel-lang-core v0.10.0 (/build/source/core)` does not have feature `comrak`. It has an optional dependency with that name, but that dependency uses the "dep:" syntax in the features table, so it does not have an implicit feature with that name.
```

I applied a sed workaround from https://github.com/NixOS/nixpkgs/pull/324823 and nickel builds OK now. Not sure if it's worth reporting to upstream.
"""

part from the changes
