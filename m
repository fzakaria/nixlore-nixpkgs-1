From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luksroot: add a boot.initrd.luks.devices.DEV.cryptsetupOpenExtraArgs option passthrough
Date: Mon, 12 Feb 2024 20:35:04 +0000
Message-ID: <281880.c1939529520@nixpkgs.nixlore.dev>
In-Reply-To: <281880@nixpkgs.nixlore.dev>
References: <281880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281880#issuecomment-1939529520
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you name a usecase for this? I think this would make it easier to evaluate and review this PR.

There is a multitude of tunables that can be passed to the LUKS mode of `cryptsetup open`, as per `man cryptsetup-open`:

> <options> can be [--key-file, --keyfile-offset, --keyfile-size, --readonly, --test-passphrase, --allow-discards, --header, --key-slot, --volume-key-file, --token-id, --token-only, --token-type, --disable-external-tokens, --disable-keyring, --disable-locks, --type, --refresh, --serialize-memory-hard-pbkdf, --unbound, --tries, --timeout, --verify-passphrase, --persistent]

This list actually misses some parameters that in the current implementation of `cryptsetup`  are only used at default values, such as in the fused `cryptsetup`+`integritysetup` layout -- which can be a big problem, if for whatever reason (e.g. performance tuning) these defaults are undesirable -- such as `--journal-watermark`, `--journal-commit-time`, `--buffer-sectors` etc.

These parameters, fortunately, can be configured via the separate `cryptsetup` / `integritysetup` mode of operation -- for which https://github.com/NixOS/nixpkgs/pull/281895 is instrumental.

But that's just one of possible motivations, of course.
