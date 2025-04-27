From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove useFetchCargoVendor
Date: Sun, 27 Apr 2025 11:38:02 +0000
Message-ID: <402152.c2833412876@nixpkgs.nixlore.dev>
In-Reply-To: <402152@nixpkgs.nixlore.dev>
References: <402152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402152#issuecomment-2833412876
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My view is, reviewers should either ignore it or recommend adding it (stating that it is required for an easy backport).
> I don't know why people would recommend removing it, though.

I thought removing it would require a rebuild, and sometimes treewide removal will be trapped in doubts like "prove this can be rebuild". It is appropriate to let people know in time that they no longer need this attribute, otherwise we will generate more garbage in tree.

> `useFetchCargoVendor = true` is a NOOP for 25.05, but required if we want to backport PRs to 24.11
> So: it doesn't hurt if it's there.

Yes, backporting is a valid concern, I think. Maybe we should wait until like after the end of June before starting to actively correct this practice (so 24.11 will no longer be supported), including adding warning to it.
