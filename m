From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Tue, 15 Jul 2025 11:18:15 +0000
Message-ID: <425384.c3073208341@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3073208341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, when I build `postgresql_jit` (which uses `withPackages`), I get this:

(Edit: nvm, that was a different derivation's build log there in my earlier version...)

```
building '/nix/store/q6dqswkjrfdy8zgg25yjdfzpa8spxpki-postgresql-and-plugins-17.5.drv'...
created 370 symlinks in user environment
/nix/store/nxkilcrxklffnakjipryq3zyvsl6938h-postgresql-and-plugins-17.5-dev
```

Which doesn't run the fixupPhase, indeed.

I can't find any code to verify this claim:

> The used buildEnv helper doesn't run the regular postFixupHook

Where does this happen? I think the phases should normally be run, but I can't find where they are disabled.
