From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Sat, 12 Oct 2024 01:52:04 +0000
Message-ID: <345404.c2408297608@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#issuecomment-2408297608
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For whatever reason, I was thinking adding the version would let people have multiple versions of a package in their environment lol.

That makes sense, though if someone for whatever reason wants two slightly different derivations with the same version at once, that will still be a problem.

If you are using two versions at once, you could always change the name of one with `overrideAttrs`. IMO, I'd rather have the consistency of having to do that every time rather than hope that there's no version collision - but I'm not terribly fussed either way.

> Wouldn't people just reference `$out/bin/${meta.mainProgram}` `(lib.getExec)`?

I'd imagine so, yes. I was thinking more about cases where Nix is not involved.

For example, say you build a number of apps for the Web, and host the linkFarm containing them with a web server. The browser would cache some files -  but if those paths change after an update, that cache would be unusable, even though not every file may have changed.

This is of course a very specific scenario, but I imagine it could affect other things of this nature like file indexing or shell caches.
