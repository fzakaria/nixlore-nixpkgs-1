From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:14:12 +0000
Message-ID: <353158.c2453035144@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453035144
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing it now leads to one problem though: The last postgresql_12 in nixpkgs-unstable will be the **second** to last minor version. This means whoever is stuck on v12 right now and just "goes forward as much as possible" **or** whoever pins v12 from an older commit (I saw that one, too) will not get the latest minor. (Side note: I know for a fact that a CVE will be fixed in the last minor, because I reported it)

I wonder whether we could do the following:
- Remove postgresql_12 right after branch-off in 24.11 only.
- Wait for the next minor release (which is up soon) and bump the version to the latest minor in `master`.
- Remove v12 in `master` right after.

Or something else?
