From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: failed to load steamui.so
Date: Fri, 14 Mar 2025 18:42:10 +0000
Message-ID: <388721.c2725488592@nixpkgs.nixlore.dev>
In-Reply-To: <388721@nixpkgs.nixlore.dev>
References: <388721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388721#issuecomment-2725488592
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this using
```
  programs.steam = {
    enable = true;
    package = steam-nixpkgs.steam;
  };
```
where `steam-nixpkgs` is a nixpkgs Flake input from the `nixos-unstable` branch that I exclusively use for this, and the revision (commit hash) of that input is `2d1f829b2924c788640e50573a86a25a78bdb36f` or later.
I gave up on testing the commit before that (`19dca276e58a48b64dd3eedd03a48af817b4f55c`), it takes forever to build for me.
But using the commit before THAT (`9562d26ef08430dfd399ca44199341daaab33ffc`), steam still works fine for me.

So I guess either `2d1f829b2924c788640e50573a86a25a78bdb36f` or `19dca276e58a48b64dd3eedd03a48af817b4f55c` broke it?
