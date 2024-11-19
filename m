From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Tue, 19 Nov 2024 19:37:14 +0000
Message-ID: <357162.r2446494397@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#pullrequestreview-2446494397
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can break packages that have a call to `ant` inside of their build process.

e.g. the last time I encountered this situation was with `rstudio`, where `cmake` calls `ant`:

With this change, both `cmake` and `ant` try to override the buildPhase, and I guess `ant`'s setup hook happens to get called earlier, thus the `cmake` build doesn't run. Also, since `build.xml` does not exist, it just errors out.

I guess we could just add `dontUseAntBuild`.

Personal opinion:
Hooks should not be directly included with the package they're wrapping.
I would be happier with an `antHook` than with `ant` having this default behaviour.
This would also not randomly break packages.
