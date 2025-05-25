From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows: cleanup & refactor checkouts
Date: Sun, 25 May 2025 19:36:24 +0000
Message-ID: <410791.c2908034889@nixpkgs.nixlore.dev>
In-Reply-To: <410791@nixpkgs.nixlore.dev>
References: <410791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410791#issuecomment-2908034889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using worktrees, two things break:
- `nix flake check` in eval aliases - not sure whether that would work without `.git`
- `nixpkgs-vet`, which has this:
```
  filtered =
    with lib.fileset;
    path:
    toSource {
      fileset = (gitTracked path);
      root = path;
    };
```

So this does depend on the git repo via `gitTracked` -> `builtins.fetchGit`.

It only makes a small difference of a few seconds, so I wouldn't want to introduce more workarounds for it. Once this is fixed in Nix, we can take advantage, though. But it's not blocking anything else either.
