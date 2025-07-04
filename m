From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Fri, 04 Jul 2025 09:24:03 +0000
Message-ID: <420888.c3035156301@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3035156301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to triple check building the iso from an updated nixpkgs input in `nixos-apple-silicon`
> 
> This m1n1 should be functionally suitable. The other interfaces like cross-comp and logo overrides can be better iterated afterwards.

I think cross-comp is nice, we shouldn't actively _drop_ code people added to make it work. I'm ok with dropping code that became unnecessary, but we shouldn't actively break cross-comp because we don't want to copy a few lines more (and reason which ones are still needed).

There's other things in the m1n1 output, like like all the tools to interact with the bootloader from elsewhere.
I'm not 100% sure what the right approach for this is (maybe the tools should be split into another package), but we can't delete the package from nixos-apple-silicon without having a replacement.

I propose to draft this PR, and do some of the cleanup/restructuring in nixos-apple-silicon before moving it over. It seems too risky to me to end up breaking users with the current approach.
