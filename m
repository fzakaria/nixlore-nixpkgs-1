From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Mon, 11 Nov 2024 17:33:29 +0000
Message-ID: <354513.c2468700680@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2468700680
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answers.

Regarding @Frontear's comment, I love NixOs, but there are many cases where the "nix way" is just not practical. E.g. just try to develop with npm/java/… or any other language that likes to download pre-built binaries. I could certainly try to find a way to package each dependency, but nix-ld is really practical to do a rapid prototyping before losing time on packaging. You can't imagine how much time I saved thanks to nix-ld, and in my opinion a good distribution must also be practical, not just beautiful theoretically. Similarly, testing a nightly-build package/a package not yet present in nixpkgs is impossible to do without nix-ld or losing 40mn (if not more) just to see how to package it properly. Finally there are some software maintainers that ask you to test their software with the binary they provide to be sure the bug is in their software and not in the way it was packaged… yet another use case for nix-ld. Yet, if you don't like nix-ld you can still disable it while understanding that some users may have a use-case for it.

@Mic92  thanks, collisions and incompatibilities are indeed interesting questions, that's also why I proposed to add a filter function to manually remove possibly conflicting libraries. Another solution could be, maybe, to take the newest version of each library by default, or something along this line… Or maybe to manually hardcode a large list of common libraries if it's too hard to do? Steam could indeed be a good starting point. (Or both approaches are maybe not incompatible)
