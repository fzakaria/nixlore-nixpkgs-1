From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 19:04:24 +0000
Message-ID: <409110.c2895511621@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2895511621
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I don’t really understand. We have multiple mirrors in the first place based on the idea that connections to one of the earlier ones might fail, so I don’t think “previously wasn’t used” is strictly correct.

Here's what I am (very slightly) worried about.

Before this patch, assuming that the first mirror in the list returned the FOD-hash-appropriate contents, a `nix-build --check whatever.src` would succeed.

Let's use as our example `pig` which is hosted at `mirror://apache/pig/${pname}-${version}/${pname}-${version}.tar.gz`. When I run `nix-build --check pig.src`, I'm not in fact checking whether every mirror returns this information -- just the first one.

So all I _really_ know is whether <https://dlcdn.apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz> works -- not whether [ftp://ftp.funet.fi/pub/mirrors/apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz](ftp://ftp.funet.fi/pub/mirrors/apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz) worked, let alone any of the others.

After this patch, I'm checking to see whether https://downloads.apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz works.

The testing I want to perform is this:

1. For every derivation which uses any mirror modified in this PR
2. For every entry in the mirror list
3. Does that realized URL correctly download something that matches the given hash in the derivation

I'm willing to relax this and do a bunch of spot checks then merge. But I want to be able to do the full thing.
