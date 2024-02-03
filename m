From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:27:25 +0000
Message-ID: <285089.rc1477109938@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477109938
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +            //
> +            // FIXME: `builtins.unsafeGetAttrPos` will return the same position for all attribute
> +            // paths and we can't really know which one it is. We could have a case like
> +            // `foo.bar = callPackage ... { }` and trying to determine if `bar` is a `callPackage`,
> +            // where this is not correct.
> +            // However, this case typically doesn't occur anyways,
> +            // because top-level packages wouldn't be nested under an attribute set.
> +            return Ok(None);

Interesting. 🦶🏻 🔫
