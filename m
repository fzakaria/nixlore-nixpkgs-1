From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Sat, 22 Jun 2024 14:45:05 +0000
Message-ID: <278663.c2184058533@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#issuecomment-2184058533
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we've found a circular dependency! `cl-plus-c.asd` <-> `cl-autowrap.asd`. I wonder how will `sdl2` behave - it depends on both!  There could be exciting behavior when someone overrides one but not the other. On the other hand, merging them into a single "jumbo" package is not ideal, because some packages depend on just one. At the same time, the jumbo variant would conflict with the base variants in the source registry. I wonder how does Guix do it?
