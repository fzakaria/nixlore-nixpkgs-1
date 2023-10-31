From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Tue, 31 Oct 2023 10:50:17 +0000
Message-ID: <262648.rc1377398683@nixpkgs.nixlore.dev>
In-Reply-To: <262648.rc1368097820@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.rc1368097820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1377398683
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,56 @@
> [...]
> +
> +As mentioned above, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute. A builder like this is said to support **function-based attribute recursion**.
> +
> +As [`stdenv.mkDerivation`'s support of function-based attribute recursion](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style builders don't necessarily come with such support.
> +
> +The Nixpkgs library function `lib.customisation.extendMkDerivation` can be used to define a builders with recursive attributes support from an existing one.
> +
> +### Example {#ssec-build-helpers-finalattrs-example}

Thank you for telling me that!

BTW, this part of documentation seems to be a duplication of the function reference of `lib.extendMkDerivation`. I originally write it here just because `lib.customization` was not included in the function reference then.

I think we should either:
1.  Link from here to the function reference, or
2.  Link form the function reference to here.

The first one sounds more sensible to me. It's a pity that we don't have a way to link against the documentation of each function.
