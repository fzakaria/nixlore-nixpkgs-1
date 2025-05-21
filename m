From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 04:53:41 +0000
Message-ID: <409110.r2856257082@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#pullrequestreview-2856257082
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Semantically, I would not quite say that is true. You are checking the first one *if it works*. The only reason we have the backups is that it might *not* work. The mirror list only makes sense if we assume these properties:
>
> 1. The first link may not always work (because of transient conditions on either side of the connection, or because a link went 404).
> 2. Any links that *do* work will return the same hash.

also

3. The user is running `nix-build` on a host from a country that a particular mirror does not want to work with, or the user has all of its traffic routed through TOR.

    In this case, default mirrors frequently refuse to work, and thus alternatives are very useful.

    **In fact, I know for certain that the removal of `https://download.savannah.nongnu.org/releases/` line will break over-TOR builds for packages hosted on Savannah.**

4. When the `/etc/ssl/certs/ca-certificates.crt` is outdated, like when updating a really old NixOS system to a new release, the HTTPS mirrors might not work.

    **Thus, removal of unencrypted mirrors will break such updates (and `tarballs.nixos.org` won't help!).**

Therefore, I approve of the changes that remove dead URLs and fix and add more canonical mirrors. But I disapprove of other removals.

Whether the canonical mirror or the dispatcher, when available, should be the first element in the list is unclear to me. I assume that the dispatchers going first has a technical reason and I would be uncomfortable with changing it without knowing the effects of such a change.
