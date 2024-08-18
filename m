From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Sun, 18 Aug 2024 13:31:27 +0000
Message-ID: <334633.r2244309876@nixpkgs.nixlore.dev>
In-Reply-To: <334633@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#pullrequestreview-2244309876
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice find :+1: It looks like this makes hwinfo output quite a bit more information than before.

```console
$ nix run .#hwinfo > a
$ nix run nixpkgs#hwinfo > b
$ wc -l a b
  27043 a
   6651 b
```

It would be nice if this could be accomplished without wrapping hwinfo, as seen in the suggestion. That said, this PR already solves a deficiency with hwinfo, so I'm already fine to see this merged :+1:

This was also a reminder for me to look into moving this to `pkgs/by-name` and use `--replace-fail` in other parts of this package :+1: I'll look into that after this merge.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
