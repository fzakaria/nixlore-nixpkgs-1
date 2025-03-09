From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 09 Mar 2025 16:58:29 +0000
Message-ID: <388463.c2708961047@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2708961047
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nice, I just started doing the same thing. Didn't get very far yet though -- just the by-name change below.

> sounds like a good idea, I'm not an expert at this but I think we can lock the module changes behind `system.stateVersion`?

I would just set dovecot to continue being 2.3 for now, or set the module to use 2.3, and have it print a warning when used so people manually update to 2.4. Then in the next release cycle, 2.3 can be removed and hard error.

I'm not sure if this is exactly how this is usually done, but take a look at how it was done for Kanidm for example. https://github.com/NixOS/nixpkgs/pull/357734

Please also move the package to by-name while you're at it (see https://github.com/2xsaiko/nixpkgs/commit/push-mputwrznzqyv).

> I would also like to explore whether or not we can use `settings` for all dovecot config instead of some options combined with `extraConfig` - i.e. [NixOS/rfcs#42](https://github.com/NixOS/rfcs/pull/42).

https://github.com/NixOS/nixpkgs/pull/286184 is a start for that.
