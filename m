From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Tue, 20 Feb 2024 21:14:24 +0000
Message-ID: <289108.c1955108286@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1955108286
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be possible to automatically enable gpu acceleration if a graphics card is detected, like if the kernel has gpu driver modules enabled? Or is that information not available within nixpkgs?

Doing that kind of thing from inside a Nix package goes against how Nix wants to do things, because you want to abstract away the build host and get the same output every time. So in nixpkgs it makes sense to have an explicit switch for these kinds of things and decide deliberately about enabling or disabling it.

> I'm also going to try looking into compiling ollama without it's custom build script, using libraries built with nix.

~Take a look at https://github.com/NixOS/nixpkgs/pull/289165 for that if you have not seen it.~
I hope https://github.com/NixOS/nixpkgs/pull/289165 will get that to work.
