From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Sun, 19 Nov 2023 21:50:06 +0000
Message-ID: <267670.c1817988388@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1817988388
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like somehow on MacOS `./some/script.sh` can ignore the shebang depending on current shell and/or if `env` is command prepended (either MacOS one or from nixpkgs). Which in turn can cause using `/bin/sh` rather than `bash` (in some surroundings it'd even be nixpkgs version of bash/bin/sh :thinking: ).  And looks this hijack only happens for scripts (`#!/bin/echo 123` seems to be always respected)

So it does seem like #266847 is the trigger. But maybe it is MacOS or bazel to blame on breaking/relying that shebang is respected or maybe that `/bin/sh` and `env` would respect shebang on `./some/script.sh`.

Looks like this behavior doesn't happen with NixOS /bin/sh&env, but didn't test on other distros yet.
