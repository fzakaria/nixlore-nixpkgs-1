From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: allow overriding the pnpm version
Date: Tue, 29 Apr 2025 11:18:31 +0000
Message-ID: <402770.c2838438600@nixpkgs.nixlore.dev>
In-Reply-To: <402770@nixpkgs.nixlore.dev>
References: <402770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402770#issuecomment-2838438600
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would have been much easier if fetchDeps wasn't defined in pnpm itself
> 
> I wouldn't mind changing this during the next release cycle. At the time I thought it was quite elegant, but I do recognise that it breaks some of the conventions in Nixpkgs.

Can you give a quick example of how would it look like?

What I imagine is either:
- making it a top level attribute, like `pnpmFetchDeps`
- having a [`buildPnpmPackage`](https://github.com/NixOS/nixpkgs/issues/317927)
- add support for `buildNpmPackage` that could detect a pnpm project and use `pnpm.fetchDeps` in the background, but initially this sounds like a bad idea

And I don't see how would those solve this problem, we'd just set the `pnpm` attribute passed to them similarly of how this PR does it.
