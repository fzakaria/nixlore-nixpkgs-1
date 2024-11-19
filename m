From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Tue, 19 Nov 2024 21:44:47 +0000
Message-ID: <357395.c2486814999@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2486814999
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, but I don’t love `false` here, semantically. (What would `true` be?)

I would prefer `null` or perhaps an explicit placeholder value, if those are options.

(Or, semi‐serious straw proposal: `foo = "@foo@";` would “naturally” have the semantics we want… (and would simplify the implementation, since we could continue doing the replacement and just treat `@foo@`s present in the replacements as things to ignore during scanning?))
