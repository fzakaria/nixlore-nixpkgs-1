From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't repeat the keep_going argument
Date: Sat, 30 Nov 2024 11:34:30 +0000
Message-ID: <360287.c2508931409@nixpkgs.nixlore.dev>
In-Reply-To: <360287@nixpkgs.nixlore.dev>
References: <360287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360287#issuecomment-2508931409
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the worst case if someone complains, it should be easy to bring back the old behavior.

We convert the `--keep-going` to [BooleanOptionalAction](https://docs.python.org/3/library/argparse.html#argparse.BooleanOptionalAction), and them we check if `flake_build_args["keep_going"] is None`, if yes we replace with `True`, else we just respect the user choice.

But again, not sure if worth it.
