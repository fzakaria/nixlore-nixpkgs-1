From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Wed, 09 Apr 2025 02:59:35 +0000
Message-ID: <394620.c2788159340@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2788159340
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nix.dev/manual/nix/2.28/language/builtins.html#builtins-placeholder also seems to return the 'different' out path when rebuilding without a sandbox. I wonder if it'd make sense to propose a change in upstream nix to have `placeholder` return the original path when rebuilding.

I feel like that would break a lot of existing uses of `placeholder` that use it to decide where to store things.

macOS does have `chroot`, so it might be possible to improve the sandbox by using both that and macOS's actual sandboxing feature, but it doesn't have bind mounts meaning that all the inputs to builds would have to be copies or trees of hardlinks.

A more realistic solution might be to change the way `--rebuild` works: moving the original build out of the way so that we can use the correct path wouldn't make sense, since that might be in use, but if we build it once in the incorrect path, move that one out of the way, and then build it a second time in the same incorrect path, that should correctly test whether or not a build is reproducible (even though it won't necessarily reproduce the same output as the regular derivation).
