From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Mon, 30 Dec 2024 09:21:44 +0000
Message-ID: <368091.c2565227505@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2565227505
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was able to fix the build with this commit: [bendlas@a468e26](https://github.com/bendlas/nixpkgs/commit/a468e26caae2de75d7d7b15de30f2a146b7c5b0e)
> 
> And I can fix the build with the commit in this PR - just changing a bash comment. Thus, I'm not sure whether the removal of references is really necessary here or fixing the actual issue.

To double-check, I built postgresql_14 with the `lib.disallowedReferences` check for "man" removed. I can't find any reference to the man output in the lib output.

But: When I remove the `lib.disallowedReferences for **doc** (and keep man), then the build succeeds...

So it's really: Anything that changes the derivation in any way... makes the build succeed. Another random example: I changed the order of two configure flags - the build succeeds.
