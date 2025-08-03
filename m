From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: stdenv.mkDerivation: catchable and customisable meta-rejection
Date: Sun, 03 Aug 2025 15:43:52 +0000
Message-ID: <376228.c3148504451@nixpkgs.nixlore.dev>
In-Reply-To: <376228@nixpkgs.nixlore.dev>
References: <376228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376228#issuecomment-3148504451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, no consistent way exists to _determine_ whether a package has been meta-rejected (not even `builtins.tryEval`).

My understanding is that `meta.available` does this.

By default it does it for the package itself only, without considering dependencies. But there is an undocumented config option `checkMetaRecursively`. When set to `true`, this will consider dependencies, too.

> In addition, we have a user-defined rejection `meta.broken`, but it doesn't allow developers to specify the _reason_ for the breakage/constraint

I believe this would be addressed by the accepted, but not implemented-yet [RFC 0127: `meta.problems`](https://github.com/NixOS/rfcs/pull/127).
