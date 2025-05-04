From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 20:33:04 +0000
Message-ID: <404121.c2849405538@nixpkgs.nixlore.dev>
In-Reply-To: <404121@nixpkgs.nixlore.dev>
References: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121#issuecomment-2849405538
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally that could be a function like the rest of the options.

To reiterate, we have identified three issues here:

1. `key = [ true true ];` should correspond to `[ "--key" "--key" ]`.
  - Unresolved issue: what happens if we have `key = [ false false ];`, or `key = [ true false ];`?

2. The auxiliary functions should be somehow available to the user, to mitigate the UX issues of overriding them.

3. `optionValueSeparator` needs to be rewritten into a function call in order to allow the separator to change based on the contents of the key or value.
