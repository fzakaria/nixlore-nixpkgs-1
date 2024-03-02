From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Sat, 02 Mar 2024 21:12:00 +0000
Message-ID: <285362.c1974910576@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1974910576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't think of a reason this shouldn't work with big argument lists.

Your patch basically does `go build $(go list ...)`, correct? If the return value of `go list` is too long, this will break.

> Kubernetes package isn't affected by this, as its derivation overwrites the buildPhase and also don't execute tests. Any other idea for larger projects to test?

I'd probably use `kubernetes` and comment out the build phase (and probably add a `set -x` in `preBuild`). If the argument list is too long, you'll notice.
If kubernetes isn't affected by this, I think it's OK to leave it in our patch as-is. Alternatively, perhaps something like `xargs -P$JOBS`?
