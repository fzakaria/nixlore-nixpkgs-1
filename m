From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.buildPackages.rustc: reuse build platform compiler
Date: Sat, 17 May 2025 15:18:42 +0000
Message-ID: <407790.rc2094147558@nixpkgs.nixlore.dev>
In-Reply-To: <407790.rc2094080045@nixpkgs.nixlore.dev>
References: <407790@nixpkgs.nixlore.dev> <407790.rc2094080045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407790#discussion_r2094147558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -97,24 +98,60 @@ in
> [...]
> +          #
> +          # The longer‐term fix would be to get Rust to use a more
> +          # nuanced understanding of platforms, such as by explicitly
> +          # constructing and passing Rust JSON target definitions that
> +          # let us distinguish the platforms in cases like these. That
> +          # would also let us supplant various hacks around the
> +          # wrappers and hooks that we currently need.
> +          if fastCross && lib.systems.equals stdenv.targetPlatform pkgsStatic.stdenv.targetPlatform then

OK, I read through the code-comment now (:D) and here's my thoughts:
- We have a similar case for GHC in #383165. Same thing: The compiler looks at target triples only and then figures "this is native" and falls flat. (The linked PR tried multiple different things and is a bit of a mess right now - doesn't fully work as intended, yet)
- Thus, I believe, any solution must involve a comparison of that target triple - because only then you know whether you need to fix any of Rust's assumptions. This is not because comparing systems would be a good idea, but to mimic Rust's behavior.

> we only want it when the only difference is static, since that’s where Rust falls down

I think the "only" is wrong here in both cases. Rust will have a problem if there is a difference for static, no matter whether there are other differences (except triple ofc), right?

So, my suggestion is:

```nix
stdenv.hostPlatform.config == stdenv.targetPlatform.config && stdenv.hostPlatform.isStatic != stdenv.targetPlatform.isStatic
```

(maybe host/target needs to be build/host, dunno, it often behaves differently than what I expect...)
