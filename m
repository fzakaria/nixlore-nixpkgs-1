From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Thu, 16 Nov 2023 08:11:41 +0000
Message-ID: <267670.c1813969530@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1813969530
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also does it matter? `get_realpath` is only called in a pipe, and I don't see the script setting `pipefail`.

The top-level script doesn't fail here when issue is triggered.
Manifestation is that `get_realpath` returns empty string and no error for a path that is resolvable and all hops are accessible.
It looks like it does so when `next=` as expected but then instead of ignoring `readlink` exit code, checking for empty string and returning `previous` the `get_realpath` decides to fail on sub-shell failure so prints nothing, and then as you mention with lack of `pipefail` the failure is ignored and output is treated as empty string further
