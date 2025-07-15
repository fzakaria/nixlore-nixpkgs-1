From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Tue, 15 Jul 2025 11:21:36 +0000
Message-ID: <425384.c3073218940@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3073218940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the builder for `buildEnv` indeed does only this:

```
      ${buildPackages.perl}/bin/perl -w ${builder}
      eval "$postBuild"
```

I see it now... that's really annoying.
