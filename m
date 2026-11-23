From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Nov 2026 08:18:45 +0000
Message-ID: <376299.c7095297788@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-7095297788
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem still occurs when you update bun.

I had an AI figure this out for one of my projects a while back. Using bun v1.4.4, and the `bun pm cache pack` and `bun pm cache unpack` commands:
1. set HOME/BUN_INSTALL_CACHE_DIR
2. strip pre/postinstall scripts from package.json
3. `bun install --frozen-lockfile --ignore-scripts --no-progress`
4. pack the bun deps to a temporary file - `bun pm cache pack "$TMPDIR/pack.bin"`
5. set directory to restore to - `export BUN_INSTALL_CACHE_DIR="$TMPDIR/restore"`
6. unpack deps to that directory - `bun pm cache unpack "$TMPDIR/pack.bin"`
7. sanitize the symlinks produced from the pack - `bun "${./sanitize.ts}" "$BUN_INSTALL_CACHE_DIR"` (see POC)

the pack/unpack round-trip makes the dependencies byte-reproducible
the pack file itself contains absolute path symlinks that contain the path of the build directory
unpacking it still produces the same symlinks but the files are now byte-reproducible (no timestamp workaround needed like in earlier threads)
example, before:
`lrwxrwxrwx 1 xela users 38 Nov 23 02:49 '1.4.2@@@1' -> '/tmp/xxx/@1password/connect@1.4.2@@@1'/`

the sanitizer rewrites the symlinks to be relative paths instead:
`lrwxrwxrwx 2 root root    17 Dec 31  1969 '2.9.1@@@1' -> '../yaml@2.9.1@@@1'/`
which makes them also reproducible

i had the same AI extract it from my personal project and make a small POC using opencode's dependency tree
https://github.com/itzTheMeow/temp-nixpkgs-poc
Assisted-by: OpenCode (GLM 5.3 Flash)
obviously wouldn't expect this to be copied verbatim, but it gets the point across
really the only important files are bun/cache.nix and bun/sanitize.ts

not sure how this fits into the existing work, but i figured i would share a POC for at least the dependency reprod part
this still requires the dependency hashes to be per-system

this does *require* bun 1.4.4 for the `pm cache` commands, which looks like its in unstable already
