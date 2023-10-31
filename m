From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Tue, 31 Oct 2023 17:08:08 +0000
Message-ID: <262648.rc1377917280@nixpkgs.nixlore.dev>
In-Reply-To: <262648.rc1377897758@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.rc1377897758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1377917280
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/build-helpers.chapter.md b/doc/build-helpers/build-helpers.chapter.md
> @@ -0,0 +1,106 @@
> [...]
> +As mentioned above, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +A build helper like this is said to accept **fixed-point arguments**.
> +
> +As [`stdenv.mkDerivation`'s support of fixed-point arguments](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style build helpers don't always come with such support yet.doc/nixos
> +
> +### Defining a build helper with `lib.extendMkDerivation` {#ssec-build-helper-extendMkDerivation}
> +
> +The Nixpkgs library function `lib.customisation.extendMkDerivation` can be used to define a build helper with fixed-point arguments support from an existing one. It can also bring fixed-point argument support to existing builders as a slight wrapper around the original definition.

> Edit: Oh I see it's only part of #234651, then this PR isn't ready yet, I'll mark it as a draft to prevent merging.

Ahh! Thanks a lot for reminding! I forgot that #234651 hasn't been merged.
