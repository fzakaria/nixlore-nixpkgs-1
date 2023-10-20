From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Fri, 20 Oct 2023 20:56:12 +0000
Message-ID: <262301.c1773383399@nixpkgs.nixlore.dev>
In-Reply-To: <262301@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301#issuecomment-1773383399
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the type signature of `lib.makeOverridable` (the previous one I wrote is wrong), and add parenthesis in some type signatures to  avoid assumptions about the precedence of the pseudo code type operators `|` and `->`.

How do we represent the [union type](https://en.wikipedia.org/wiki/Union_type) in the type signature documentation? Is it `A | B`, `A + B` or `oneOf(A, B)`?

I prefer `|` as it is intuitive. `&` can therefore be used to represent the [intersection type](https://en.wikipedia.org/wiki/Intersection_type), e.g.
```
setFenctionArgs :: (AttrSet -> a) -> { <b_i> :: Bool } -> (({ <b_i> } -> a) & AttrSet)
```
