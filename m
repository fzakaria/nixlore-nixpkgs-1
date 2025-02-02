From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI does not request review on some prs
Date: Sun, 02 Feb 2025 20:11:51 +0000
Message-ID: <378595.c2629537907@nixpkgs.nixlore.dev>
In-Reply-To: <378595@nixpkgs.nixlore.dev>
References: <378595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378595#issuecomment-2629537907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one of the xanmod prs was a rebuild of a kernel and did not ping anyone.

Yes, that was the case that I am "fixing" (i.e. throwing a proper error) in #378909.

> not sure why maintainers.json is empty but xanmod has maintainers.

maintainers.json is a CI artifact, which is created in "Eval / Comparison". It was empty in that specific case, because no **changed attributes** were present. This was the refactor-only PR, which didn't cause any rebuilds. This is unrelated to whether the package has maintainers or not.

The maintainer ping doesn't operate on "changed files" alone. It takes "changed attributes" (= rebuilds) and "changed files" and draws a connection between the two. But if there are no rebuilds, there can't be any maintainer pings.

I'm not saying this is great, but I don't see an easy way to fix it... and it has been like that "forever", i.e. ofborg has been doing it like that.
