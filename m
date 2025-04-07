From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 09:57:15 +0000
Message-ID: <394620.c2782766181@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782766181
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the sandbox isn't supported by default in darwin? I don't see any reference to the 'final' output path in the environment of the unsandboxed build 😕

Indeed, the sandbox is off by default on Darwin (and I keep it off because there seems to be some size limit on the derivations you can build which my system config is too big for). Turning it on doesn't seem to fix this though. Maybe however the sandbox is implemented on Darwin, it doesn't support changing the meaning of paths, only blocking access to them? For instance, Nix on Darwin still uses `/tmp/nix-build-*` rather than `/build` for the build directory regardless of whether the sandbox is on.
