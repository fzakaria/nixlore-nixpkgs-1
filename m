From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Wed, 11 Sep 2024 03:39:09 +0000
Message-ID: <340633.c2342555521@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2342555521
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Steam has been using its own packaged runtime libraries for a very long time now, with no supported option to switch this off.

Right but only for steam itself. Native titles run through steam will attempt to use the fhsenv's binaries unless they opt-into using the Steam linux runtime or you force its usage.

This is why you need to be a bit more careful about dropping old versions of software in Steam's fhsenv; their intended use is by games. Most games are legacy abandonware after a year or so and are still enjoyed many decades after being abandoned.  
We can't just drop things out of the steam fhsenv just because they're old/legacy. Fixing build failures in legacy software is likely to be a disproportionate effort, so in this case it probably couldn't really be avoided but we shouldn't strive to remove legacy packages from the Steam fhsenv.
