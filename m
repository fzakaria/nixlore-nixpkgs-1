From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Mon, 16 Oct 2023 14:58:54 +0000
Message-ID: <261137.c1764673816@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1764673816
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a long term solution to just integrate https://github.com/jeslie0/npm-lockfile-fix into `buildNpmPackage`?

We have a different solution for that in the works. I'm rewriting the lockfile fixup code to allow for it, but basically we'll be able to inject that data in without having to fix the lockfile manually and then vendor a whole fixed lockfile. This will also be related to implementing `importCargoLock`-like functionality for npm

> But long term it should be better to have this be sorted automatically. I actually don't understand why the `package-lock.json` is so non-deterministic.

Because the npm project does not always consider non-reproducibility a bug 🫠

> But ideally, these lock changes should be sent upstream, and even more ideally, npm solve this bug.

We've tried :(

> Maybe to reduce closure the utility should be implemented using Javascript directly so the derivation could use the same node using in the builder to also run the script.

We could do this, but given @winterqt and I are the ones developing it, we felt more comfortable with it in Rust

> And the extra: it's possible to parallize downloads and hashing using promises if desirable.

It already is parallel using rayon
