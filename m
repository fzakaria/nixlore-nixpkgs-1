From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Wed, 24 Jul 2024 12:20:03 +0000
Message-ID: <324071.c2247771353@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2247771353
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with `${coreutils}/bin/env --` is that, ideally, we want selectEmulator to return an _executable path_ instead of an unstructured string with some extra arguments appended—this just makes it easier to use in some contexts. We’d need some wrapping code to hide the arguments in selectEmulator, so might as well use a program that does execvp and nothing else for `canExecute` branch to avoid unnecessary layers of abstractions and indirection.

That said, I’m not really sure why emulator is a property of the platform and not a package set, i.e. `stdenv.hostPlatform.emulator buildPackages` instead of `buildPackages.emulatorFor stdenv.hostPlatform` with `buildPackages.hostEmulator` defined for convenience.

>so then I would suggest to make it a proper package, which is easy to find for users when they encounter it in an error message.

Sounds good to me, should it be in `by-name` or `build-support`?
