From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.3 -> 1.21.4
Date: Thu, 18 Jan 2024 18:03:06 +0000
Message-ID: <281543.r1830285813@nixpkgs.nixlore.dev>
In-Reply-To: <281543@nixpkgs.nixlore.dev>
References: <281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281543#pullrequestreview-1830285813
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

> Do we need a backport to 23.11 due to the security issues?

So, that's a good question and I did some research: I'm not even sure if the "Require token for GET subscription endpoint" change is actually a vulnerability: if no token is provided, an error 500 is currently given, no information seems to be leaked.

The circl library from cloudflare seems to be a transitive dependency (gitea -> github.com/go-git/go-git -> github.com/ProtonMail/go-crypto) and the CVE to be fixed is only relevant for post-quantum cryptography. However, there's an open PR only for that in go-crypto (PR 142). So to me it seems as if gitea isn't affected.

I'm not really sure if gitea flags everything touching the security-relevant parts of the software as security-related in their release notes.

That said, IIRC each minor upgrade of gitea isn't so minor after all and either breaks e.g. the API or does some non-trivial DB migrations which is why the minor isn't touched mostly because people have reservations about that.

If my analysis turns out to be wrong or a vulnerability is fixed in the future w/o a backport to the previous minor upstream, then the only way forward is marking gitea on stable as insecure unless we can agree on making an exception for gitea the same way it's the case for e.g. matrix-synapse where we also unconditionally backport updates.

cc @techknowlogick who's more involved in upstream development as well.
