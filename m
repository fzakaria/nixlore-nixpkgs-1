From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 08 Jul 2025 21:43:34 +0000
Message-ID: <409797.c3050376958@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3050376958
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h0nIg thanks for the reply.
> 
> > 1. there is a concrete requirement from @fricklerhandwerk to have a list "for dumb downstream tools"
> 
> It didn't seem to me like a requirement from @fricklerhandwerk, but an acceptance of potential usefulness of such list.
> 
> > 2. `cpe:2.3:a:libarchive:libarchive:3.7.7:*:*:*:*:*:*:*` would [not get](https://nvd.nist.gov/products/cpe/detail/63B4A694-BE88-4102-945D-40AF80A1C8E5?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Alibarchive%3Alibarchive%3A3.7.7%3A*%3A*%3A*%3A*%3A*%3A*%3A*&status=FINAL%2CDEPRECATED) matched with your code. Please do not force every maintainer to research how the software vendor publishes CVE / CPE.
> 
> One way or another each maintainer will have to research what to put in `vendor` field, because we have no way of guessing that automatically. I strongly believe that it would be more useful to have a specific CPE that would work instead of a list of guesses.
> 
> > 3. [CPEs in package metadata for better vulnerability tracking #354012 (comment)](https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2592617347)
> 
> That comment by @arianvp covered using multiple CPEs for packages that combine multiple components, not multiple guesses for the package itself. I don't think this is applicable here.
> 
> > do we all agree that it makes sense to backport this change
> 
> Yes, backporting might even work automatically as the release branch did not get far from the master yet. It would also ease backporting of other commits that will start using this feature.
> 
> It feels like we have two different views and use cases contending in this thread: one for "dumb downstream tools", another for "building a useful source of truth". Maybe we should combine these? I think we could have both `cpe` and `potentialCPEs` output fields, with the first filled out if maintainer researched the specific way that vendor uses, and the second filled out if there is no such information with all guesses for CPEs that we have.

"useful source of truth" - ok, what will you do with a source of truth? will you upload it for CVE search, or can you name a different use case?

I tried to outline that a list is required because company A can request a CVE for company B software. e.g. Redhat can request a CVE for libxml2, do you think Redhat cares about any guideline? CPE's are usually not created for each release, they are created / requested once necessary (e.g. for a published CVE). Research will not help how CPE's are usually created, because the next person will do it different. Putting the burden onto nixpkgs package maintainer to study a complex CPE documentation about which field is to get filled with what is wish-thinking.

[CVE-2025-49796](https://bugzilla.redhat.com/show_bug.cgi?id=2372385)
https://gitlab.gnome.org/GNOME/libxml2/-/issues/933#note_2467917

i can just state: i stop trying to convince you, feel free to add potentialCPEs which should always get filled. For the sake of getting the checkmark, please merge this PR and gather your experience on your own.
