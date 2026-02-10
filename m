From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 10 Feb 2026 16:33:25 +0000
Message-ID: <379864.c3879143915@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3879143915
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing, since the script calls the docpots binary directly, e.g. here: https://github.com/docopt/docopts/blob/master/docopts.sh#L158, it should use the store path, and not rely on `PATH`. I think you either need to [`resolve`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md) this or otherwise patch it out, because if you don't, conceivably, it might use whatever the user has in `PATH` instead of this package's docopts. It also implicitly depends on `awk` in the same way, so a similar argument applies there.

So the changes I'd request @endorama:

- [ ] Remove the executable bit on `docopts.sh`
- [ ] Patch `docopt.sh` to use store-paths for the `awk` and `docopts` executables
