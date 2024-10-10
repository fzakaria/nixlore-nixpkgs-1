From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix case-hack appearing in store image
Date: Thu, 10 Oct 2024 21:32:24 +0000
Message-ID: <347636.c2406075655@nixpkgs.nixlore.dev>
In-Reply-To: <347636@nixpkgs.nixlore.dev>
References: <347636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347636#issuecomment-2406075655
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * macOS doesn't technically need the case hack because the installer could have created a case sensitive volume. I believe Lix is experimenting with that, but this will take a while before the ecosystem adopts it (if we're even happy about it; probably?)

While I loathe the case hack, run with a case‐sensitive store volume, and strongly think we should standardized on a case‐sensitive store volume across the ecosystem, it’s unfortunately not quite that simple. There are lots of code paths in Nix that put stuff into `$TMPDIR` in a load‐bearing way, so we need a `/nix/tmp`. Getting Nix to use it is hard: `build-dir` is insufficient, and `$TMPDIR` on the daemon isn’t even sufficient because some of that fetching/unpacking stuff runs in `nix(1)`. There needs to be work on the Nix side to make this viable; we need a `temp-dir` setting that everything respects, to default `build-dir` to it, and to default `temp-dir` to `/nix/tmp` on macOS (and probably `/var/tmp` or `/var/tmp/nix` on Linux; see https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2334340073). See https://github.com/NixOS/nix/issues/8995 and https://github.com/NixOS/nix/issues/10746#issuecomment-2138102171 for more discussion.

I currently run `nix-daemon` with `$TMPDIR` set and wrap the Nix package with a wrapper that sets `$TMPDIR` for all Nix commands, per @lilyball, but even that behaves incorrectly with e.g. `nix shell`. Sorry to hijack this perfectly good PR with this info dump, but I keep meaning to write all this up and @roberth prompted me to get it done :)
