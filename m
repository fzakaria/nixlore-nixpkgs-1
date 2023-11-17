From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 13:50:00 +0000
Message-ID: <267640.c1816467262@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816467262
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is effectively a kernel version bump, is that still a breaking change?

I see that the 6.4.x series used for bcachefs is removed in this PR and everyone is forced to 6.7-rc1, this is a breaking change given that bcachefs is an experimental (from the perspective of mainline, upstream, etc.) filesystem. There is care and due diligence to do w.r.t. to the `bcachefs-tools`, I personally don't care that we break people's machine that are not necessarily able to recover from that because they just got on the bcachefs hype train, and they will just end up discarding the whole thing and write this as "not ready", but out of respect to Kent Overstreet and the bcachefs developers, I think we ought to be careful in how we do our bidding to minimize the support load on the bcachefs developers.

Therefore, except if people can be certain this won't cause any weird error and render someone unable to boot, let's keep both attributes, **deprecate** it (not **remove it** as it was done artificially here) and then we will remove this just after branch-off. Give people a way to migrate from 23.11 to 24.05.
