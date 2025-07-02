From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Wed, 02 Jul 2025 17:15:10 +0000
Message-ID: <421579.c3028634251@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3028634251
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that there is no clear distinction between inputs and outputs. Some are both.

I was planning to use the same definition you used in https://github.com/NixOS/nixpkgs/pull/380342 ; whatever is _passed to_ `elaborate` is an "input" and whatever it _evaluates to_ is an "output".

Although, maybe I'm thinking about that backwards and inputs don't exist as a concept until _after_ such a PR is implemented... If so, it's even simpler:

```nix
# oversimplified lib.systems.elaborate impl:
platform =
  attrs
  // functions
  // { inherit attrs functions; };
```
