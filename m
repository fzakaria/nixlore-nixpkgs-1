From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add the 'HiGHS' solver for linear programs
Date: Tue, 12 Mar 2024 20:02:08 +0000
Message-ID: <295386.r1932314144@nixpkgs.nixlore.dev>
In-Reply-To: <295386@nixpkgs.nixlore.dev>
References: <295386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295386#pullrequestreview-1932314144
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nicely done!

Result of `nixpkgs-review pr 295386` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- highs

A few suggestions, things to introduce you to, or make you aware of in case you weren't:

1. Consider moving away from use of the `rec` keyword -- `stdenv.mkDerivation` accepts either an attribute set, a function to an attribute set (`i.e.` `finalAttrs: {}`) or a binary function to an attribute set (`i.e.` `finalAttrs: prevAttrs: {}`). This functionality was added specifically for this reason: https://github.com/NixOS/nixpkgs/pull/119942. More on that discussion here: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293. In your case, I'd recommend using `(finalAttrs: { ... })` instead of `rec`, and replacing `rev = "v${version}";` with `rev = "v${finalAttrs.version}";`.
2. Consider setting `strictDeps = true;` to enforce better separation of build-time and run-time dependencies (not enforced by default). It can help reduce runtime closures and is generally a blessing when doing cross-compilation of packages. It's not super important here, but a cool thing to know about!
3. Consider quoting `$out` in `installCheckPhase` to avoid splitting on whitespace if someone has a funky NixOS store path.
4. Consider adding yourself as a maintainer, if you're willing :)

IMHO, none of these are blocking and they're all minor suggestions or things I wanted to introduce you to or make you aware of since this is your first contribution -- let me know if you're ready for merge and I'd be happy to make that happen!

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
