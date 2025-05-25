From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sun, 25 May 2025 19:25:50 +0000
Message-ID: <409348.c2908029219@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2908029219
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeh this has been a long standing issue. I think you can somewhat alleviate this issue by ordering your service after `nss-user-lookup.target` but ideally service users would start resolving earlier. As for upstream systemd having to order after this unit is not required as far as I know. we've had various ideas to fix this issue including socket activation and moving nsncd earlier into the boot chain but those are not implemented yet iirc.
> 
> [@flokli](https://github.com/flokli)

Ordering might help to make it less likely to affect other services, but essentially whenever something wants to resolve uids/gids/hosts while nscnd is not fully up, resolution can fail.

Making nsncd socket-activated might help, because that way requesting services would just stall until it's started rather than failing, but IIRC in some situation systemd could deadlock itself with this. This might not be an issue anymore, see https://github.com/twosigma/nsncd/pull/111#issuecomment-2100395076. Feel free to resurrect this PR!
