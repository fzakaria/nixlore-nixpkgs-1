From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom: 1.3.0 -> 1.4.0
Date: Mon, 29 Jul 2024 16:26:00 +0000
Message-ID: <330581.c2256379261@nixpkgs.nixlore.dev>
In-Reply-To: <330581@nixpkgs.nixlore.dev>
References: <330581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330581#issuecomment-2256379261
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat of an editorial decision: The release notes for 1.4.0 state that Promontory chipsets are [unsupported](https://ticket.coreboot.org/issues/370), and that attempting to read flash on those systems may crash the system. The [patch](https://review.coreboot.org/c/flashrom/+/68824) that removes this (broken) support only made it into the 1.3.0 release, seemingly by mistake, and the relevant code has been essentially untouched since.

I'd rather not crash the systems of unsuspecting NixOS/nixpkgs users, so I've forward-ported the patch from 1.3.0.
If anyone feels daring enough to re-enable this, they can drop the patch themselves.
