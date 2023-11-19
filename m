From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Sun, 19 Nov 2023 19:55:54 +0000
Message-ID: <267670.c1817960766@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1817960766
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next clue is that bash 5.2 runs in non-posix mode but bash 3.2 runs in posix mode and also propagates errexit to subshells. That's the difference. But not yet clear why bash 3.2 decides to run in posix mode (it'd be the case if it is invoked via `/bin/sh` but cc_wrapper.sh has bin/bash shebang and bazel code shouldn't be calling it through bin/sh either)
