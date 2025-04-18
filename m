From: "jokesper" <jokesper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement Conditional imports
Date: Fri, 18 Apr 2025 13:03:34 +0000
Message-ID: <399527.c2815412627@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527#issuecomment-2815412627
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file is still loaded, leading to a false sense of laziness. Loading the file is only avoidable with fixpoint iteration but that seems unacceptable.

does it? `mkIf` is explicitly designed to push down into the definitions.
I would say this includes modules.

`nixos/doc/manual/development/option-def.section.md`:

> The special function `mkIf` causes the evaluation of the conditional to
> be "pushed down" into the individual definitions, as if you had written:


> `options` can have `config`-like effects due to option declaration merging. The conditional module is not entirely disabled.

> What about `disabledModules`?

My implementation would still keep everything except `config` and other `imports` unconditional.
this includes `disabledModules` and `options`.

Pushing into `disabledModules` would require interleaving evaluation and exclusion of modules.
It is probably a better idea to error on such cases.
