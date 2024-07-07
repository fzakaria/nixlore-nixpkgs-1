From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Sun, 07 Jul 2024 16:01:47 +0000
Message-ID: <315337.c2212494252@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2212494252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps a table could serve as a brief explanation as to why one pattern may be preferred over the other?
> Pattern 	Overridability 	Readability 	Applicability
> `rec` 	❌ Does not automatically respond to `override`s 	❌ Recursive variables could be hard to spot and locate in a large file 	✔️ All builders
> `let in` 	❌ Does not automatically respond to `override`s 	✔️ Variables are clearly defined in the `let` portion, and used in the `in` portion 	✔️ All builders
> `finalAttrs` 	✔️ Automatically responds to `override`s 	✔️ Recursive variables are explicitly prefixed with `finalAttrs` or inherited from `finalAttrs` 	❌ Only `mkDerivation`

What's missing in this table is the performance overhead of finalAttrs. Also I probably should write proper benchmark for this, a performance decrease have been observed by several people because of the fixed input computation.
