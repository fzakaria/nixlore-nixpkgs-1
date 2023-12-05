From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 19:24:51 +0000
Message-ID: <271797.rc1416178717@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414586931@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414586931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1416178717
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -265,8 +265,14 @@ Dependencies can be broken down along three axes: their host and target platform
> [...]
> +A dependency is said to be **propagated** when some of its other-transitive
> +(non-immediate) downstream dependencies also need it as an immediate dependency;
> +for example, `dep:2` is propagated to `dep:0` (through `dep:1`) in the following
> +diagram, as `dep:2` is a dependency of `dep:0` both immediately and transitively
> +(through `dep:1`):
> +
> +![dep:2 is propagated to dep:0, as it is a dependency of dep:0 both
> +immediately and transitively (through dep:1).](./propagation.svg)

I was thinking about figures as images + captions, which, indeed don't seem to be part of CommonMark and would have to be described in our guidelines.

Maybe it was part of the docbook migration guide, because docbook did have figures, but I might have just made that up.
