From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 10:44:14 +0000
Message-ID: <354535.c2495932380@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495932380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it used more often outside of nixpkgs?
> 
> A search across GitHub could inform us about that.
> 
> Do you know how to exclude forked repositories from the GitHub code search result?

I don't know how to exclude forks, but I browsed through the results and randomly picked uses of `runInLinuxVM`. From what I can see nobody assumes that `$out` will be created for them - many have `mkdir -p $out` in their `preVM` script. Of course, in the preVM script `$out` was not created previously, yet. So anyone doing magic there needs to create it anyway.

I didn't see anyone removing the existing `$out`.
