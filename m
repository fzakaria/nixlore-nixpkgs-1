From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check-shell,lib-tests}: use cachix and avoid rebuilds on maintainers-only changes
Date: Sat, 31 May 2025 15:21:59 +0000
Message-ID: <412664.c2925325991@nixpkgs.nixlore.dev>
In-Reply-To: <412664@nixpkgs.nixlore.dev>
References: <412664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412664#issuecomment-2925325991
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one changed package seems to be `nixpkgs-manual`. I don't quite understand why this package would rebuild when I restructure the lib-tests? @philiptaron any idea?

It's because of the way that the `lib` documentation is built: it includes the whole `lib` tree, including tests, then generates documentation out of that. If [filesets worked in nixpkgs](https://github.com/NixOS/nixpkgs/pull/369694) we might be able to avoid that, but it's also just not a huge problem.
