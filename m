From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 12:59:31 +0000
Message-ID: <418496.c2993568163@nixpkgs.nixlore.dev>
In-Reply-To: <418496@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#issuecomment-2993568163
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It makes no sense to check cherry picks or request reviewers on PRs from staging-next to master, the same on backbranches or for haskell-updates into staging.
> 
> FWIW it makes perfect sense for PRs that target e.g. `staging-25.05` or `staging-next-25.05`. Maybe a better condition would be to skip when the head branch is `staging-next*`.

Note, that I didn't write "PRs targeting staging/staging-next". I wrote *from staging-next to master*. So that's exactly what you're asking for, too.

And it's precisely what these lines are doing:

```
             development: context.payload.pull_request.head.repo.full_name == 'NixOS/nixpkgs' &&
                /^staging-next|^haskell-updates$|^python-updates$/.test(context.payload.pull_request.head.ref)
```
