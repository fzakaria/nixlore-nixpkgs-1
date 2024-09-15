From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sun, 15 Sep 2024 12:02:39 +0000
Message-ID: <338432.c2351561793@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2351561793
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably because `security-wrapper` is `pkgsStatic` I guess.

That does make sense. Iirc he linux headers are called linux-headers-static in the nix store path. I didn't give it much thought apart from they are some how static as in unchanging, but I would never have guessed those are "statically linked" Linux Headers. I guess I have seen everything now.

> It's putting all `buildInputs` in `propagatedBuildInputs` to be able to find dependencies when linked as a static library.

Okay but neither security-wrapper nor linuxHeaders are libraries, so why should it be propagated? In other words why would propagating _every_ buildInput when building static sound like the right approach? I would image this generates a huge amount of wrong runtime depdencies. Does it not?

> That's not the case here so you can safely delete $out/nix-support/propagated-build-inputs.

You are aware we don't need to hot patch this, right? There's no time pressure to fix this in nixpkgs by yesterday.
