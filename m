From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 08:28:35 +0000
Message-ID: <273740.r1779086064@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#pullrequestreview-1779086064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I like this approach... It is a bit too overwhelming IMO. Why not simply create a `biber2_17` attribute, that will `overrideAttrs` of `biber`, and we'll comment near it that tectonic is it's purpose?

I'm also not sure I want to wrap tectonic with biber, and I've expressed my opinion in https://github.com/NixOS/nixpkgs/commit/08899893970493ac0300780dcf3536b6bb881f77 . However I do tend to support wrapping tectonic with the correct `biber`, as upstream fails to update the bundle for a while now, and the issue is indeed annoying in general.

The downside of wrapping Tectonic though, is that Tectonic may break again in the future when the Tectonic's TeX bundle will be updated but no new Tectonic version will be released, because we will find out about it too late, and then again we'd have to force Tectonic to use the newer Biber.

I was thinking, perhaps we can force Tectonic to use a web bundle that we know for sure is compatible with a certain Biber package? Then at least we know we will overcome the downside presented above.
