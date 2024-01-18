From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: fix build for riscv32
Date: Thu, 18 Jan 2024 08:02:04 +0000
Message-ID: <274225.c1897980857@nixpkgs.nixlore.dev>
In-Reply-To: <274225@nixpkgs.nixlore.dev>
References: <274225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274225#issuecomment-1897980857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs would it be possible to have platform patterns for compilers? If that were possible, we could use availableOn here, rather than having to duplicate the check.

Hrm, isn't the choice of compiler a property of `stdenv` rather than of `hostPlatform`?

I do think we should move the availability checking away from the platform objects and towards stdenv, in order to deal with situations like "`isRiscV -> isClang`" as well as "only if buildPlatform.canExecute hostPlatform".

Someday I will try to resurrect

- https://github.com/NixOS/nixpkgs/pull/245322
