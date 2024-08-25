From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Sun, 25 Aug 2024 17:03:18 +0000
Message-ID: <324071.c2308926367@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2308926367
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It's probably ok, but how do we test this?

@roberth, I don’t think we have any specific tests for emulators right now. I’ve tested the PR with `nix build --file pkgs/top-level/release-small.nix` rebuild on `aarch64-linux` and also `nix build --file . librsvg` (that [uses an emulator in native case](https://github.com/NixOS/nixpkgs/blob/669ce8b640c2ac856f714897aaffc5feb614ad57/pkgs/development/libraries/librsvg/default.nix#L153-L163) as well), but it’s a very brute-force way to test a change.

>>I’m not really sure why emulator is a property of the platform and not a package set
>
>Me neither. It couples lib, which was supposed to be quite independent, to the package set.
>We're already trying to get rid of functions in platforms so that equality works, so yeah, I think you're on to something.

I currently have a few non-trivial refactor PRs open and I don’t want to take on another tree wide change, but I’d like work on moving emulator selection functions from lib to pkgs (and add some tests along the way) once I’ll have enough time for this, unless somebody picks this up before me.
