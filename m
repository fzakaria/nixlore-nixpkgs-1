From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Mon, 09 Sep 2024 01:25:11 +0000
Message-ID: <340573.c2336928289@nixpkgs.nixlore.dev>
In-Reply-To: <340573@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#issuecomment-2336928289
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build 

> Looks good to me, but I don't know how conventional is the use of `stdenvNoCC`. I get that a C compiler is not needed to check the host platform, but maybe it is not worth differing from the rest of the code base for this.

It's just used to evaluate `system` here, nothing special. Using `stdenvNoCC` and `stdenv` would have the same effect. But I'd suggest using `stdenv` if you haven't introduced `stdenvNoCC` in the arguments, since it's more common.
