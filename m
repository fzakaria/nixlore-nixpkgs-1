From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Thu, 05 Mar 2026 21:26:33 +0000
Message-ID: <315337.c4007899389@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-4007899389
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


We should be cautious of encouraging blind use of one specific pattern, as each pattern has subtly semantic differences. Ideally, people should be selecting the right tool for the job; deciding whether to inherit the "current" value from the "local" fixpoint (`let` and `rec`) or react to the "final" override value (`finalAttrs` fixpoint).

When supported, `finalAttrs` should be the go to, because reacting to overridden values is usually more useful and intuitive.

In cases where a "local" fixpoint is more appropriate, using `let  in` or `lib.fix` should be preferred over `rec`. Other than extremely trivial cases, perhaps. While `rec` is often most concise, it is often more confusing and it has similar footguns to `with`.
