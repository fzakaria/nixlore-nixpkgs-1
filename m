From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Wed, 04 Dec 2024 06:17:39 +0000
Message-ID: <302050.c2516295404@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2516295404
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this (or #300550, whichever) targeting `armv7l-linux` from a `x86_64-linux` host. Hacking an overlay to not `doCheck` is sufficient to unbreak the build at that point:

        (final: prev: {
          diffutils = prev.diffutils.overrideAttrs (_: {
            doCheck = !prev.stdenv.buildPlatform.isArmv7;
          });
        })

Given that all three failures are related to C-style stack handling and stack overflow, that QEMU emulates that stack, and that this is a multi-architectural issue, it seems rather obvious that this is a bug in QEMU's arch-independent stack code. The main question is whether this is a regression, and I don't have the patience to `bisect` nixpkgs tonight.
