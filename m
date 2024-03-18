From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Mon, 18 Mar 2024 15:33:04 +0000
Message-ID: <275701.c2004230769@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-2004230769
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, with this latest push, I added a new flag to makeCWrapper, called `--resolve-argv0`. (Heavily inspired by @3541 's experiment with `--inherit-argv0-path`.) When set, it causes the wrapper to search `$PATH` for binaries matching `argv[0]`, and if it finds one, pass the full path to it along to the target. If it wasn't invoked via the path, or it can't find a matching binary, it has no effect.

Python environments now create wrappers with `--inherit-argv0 --resolve-argv0`, which causes all the environment tests to pass on NixOS. Still have to test on Darwin—building takes hours since I rebased to master. I think this would be better than the platform-specific code, and it does what Python *should* be doing, but for some reason isn't.
