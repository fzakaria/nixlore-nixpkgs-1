From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapCC, wrapBintools, stdenv: make Nix code a bit more consistent
Date: Tue, 16 Apr 2024 12:27:10 +0000
Message-ID: <304033.rc1567271553@nixpkgs.nixlore.dev>
In-Reply-To: <304033.rc1566417781@nixpkgs.nixlore.dev>
References: <304033@nixpkgs.nixlore.dev> <304033.rc1566417781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304033#discussion_r1567271553
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -328,12 +328,12 @@ in
>      assert isBuiltByBootstrapFilesCompiler prevStage.patchelf;
>      stageFun prevStage {
>        name = "bootstrap-stage-xgcc";
> -      overrides = final: prev: {

See my commit message:

> As of late, `final: prev: …` for overlays has become more prevalent in
> newer code. This is also exhibited in some code (presumably added
> recently) in stdenv. This change is not about any merits or demerits of
> any naming convention, but rather aims to make the nomenclature in
> stdenv bootstrapping consistent to lessen confusion.
>
> I've chosen to stick to `self: super: …` convention because:
>
> 1. It is more common in the code as it stands.
>
> 2. Using `final: prev: …` makes the code more confusing, als it causes
>    `prev` to be in scope alongside `prevStage`. `prevStage` actually
>    bears no relation to `prev` even though their naming suggests it,
>    making it easy to confuse them (the former is the (final) package set
>    of the previous stage while the latter is just the `prev`/`super` of
>    the overlay “chaining” on a completely fresh package set, i.e. `prev`
   doesn't even relate to the previous stage's `overrides` argument).

I'd be open to change it at a later date, though.
