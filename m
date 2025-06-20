From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: `initialPassword` and `password` behave the same
Date: Fri, 20 Jun 2025 08:39:06 +0000
Message-ID: <417727.c2990292913@nixpkgs.nixlore.dev>
In-Reply-To: <417727@nixpkgs.nixlore.dev>
References: <417727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417727#issuecomment-2990292913
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  What's the point of keeping around both options?

What I did in the past was to have a "bootstrapping config" with a standard password for desktop systems that I rotated imperatively later on and unless that regressed in the recent past, the imperatively set password was kept after that.

> see here: https://github.com/NixOS/nixpkgs/blob/fe51d34885f7b5e3e7b59572796e1bcb427eccb1/nixos/modules/config/users-groups.nix

It's weird indeed, but at least you now get a warning about this when having multiple of these options set.

I agree that the priority order is weird and I'd be fine with someone changing that (provided that the warnings are kept up-to-date).
I never did this myself since it never bothered me enough to respond to all the people bitten by this after the change.
