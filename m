From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 03:42:32 +0000
Message-ID: <395169.c2933294047@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2933294047
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most likely what is happening is that `libarchive` is failing to build on your system for unrelated reasons (sandbox, race conditions, etc.) and that changing `ld64` is just making that obvious rather than hiding it behind a cached Hydra build.

You know Emily, you told me not to run `chown` across my entire `/nix/store`, and I wouldn't be surprised if somehow I was being bitten by an unforeseen reaction. I just saw another failure in another build claiming that xattr couldn't run against `libiconv.dylib`. I think I will wipe my Nix installation and start again from scratch, just so that there are no extenuating factors.
