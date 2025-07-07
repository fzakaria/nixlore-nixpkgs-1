From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 07 Jul 2025 13:30:25 +0000
Message-ID: <409797.c3045158992@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3045158992
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h0nIg thanks for the reply.

> 1. there is a concrete requirement from @fricklerhandwerk to have a list "for dumb downstream tools"

It didn't seem to me like a requirement from @fricklerhandwerk, but an acceptance of potential usefulness of such list.

> 2. `cpe:2.3:a:libarchive:libarchive:3.7.7:*:*:*:*:*:*:*` would [not get](https://nvd.nist.gov/products/cpe/detail/63B4A694-BE88-4102-945D-40AF80A1C8E5?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Alibarchive%3Alibarchive%3A3.7.7%3A*%3A*%3A*%3A*%3A*%3A*%3A*&status=FINAL%2CDEPRECATED) matched with your code. Please do not force every maintainer to research how the software vendor publishes CVE / CPE.

One way or another each maintainer will have to research what to put in `vendor` field, because we have no way of guessing that automatically. I strongly believe that it would be more useful to have a specific CPE that would work instead of a list of guesses.

> 3. [CPEs in package metadata for better vulnerability tracking #354012 (comment)](https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2592617347)

That comment by @arianvp covered using multiple CPEs for packages that combine multiple components, not multiple guesses for the package itself. I don't think this is applicable here.

> do we all agree that it makes sense to backport this change

Yes, backporting might even work automatically as the release branch did not get far from the master yet.
It would also ease backporting of other commits that will start using this feature.

---

It feels like we have two different views and use cases contending in this thread: one for "dumb downstream tools", another for "building a useful source of truth". Maybe we should combine these? I think we could have both `cpe` and `potentialCPEs` output fields, with the first filled out if maintainer researched the specific way that vendor uses, and the second filled out if there is no such information with all guesses for CPEs that we have.
