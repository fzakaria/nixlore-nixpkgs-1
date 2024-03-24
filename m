From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 24 Mar 2024 16:55:47 +0000
Message-ID: <264126.c2016869234@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2016869234
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having some issues building Singular *only* when building Sage (something about an invalid `ioctl`: it might be related to the PS generation/`xdg-open`?).
It appears the only difference is `flint3` is overridden without BLAS, but I'm getting docbuild errors that seem to be coming from GFAN... not only that, but GFAN appears to be the primary source of doctest errors in Sage (might be related to building with C++0X).

Also, Giac is still borked, and I've still yet to solve the mystery of the extra linker flags.
