From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_alsa-ucm-conf:_1.2.15.1_=E2=86=92_1.2.15.3-unst?= =?utf-8?q?able-2026-01-29;_validate_in_alsa-lib?=
Date: Tue, 29 Jul 2025 13:38:10 +0000
Message-ID: <392058.c3132583701@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058#issuecomment-3132583701
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One optional thing. Maybe add some check for any new `exec` option in new releases, so they will not be missed when updating.
> 
> I have come with `if grep -E 'exec\s+"[-]?/s?bin/' -r $out; then echo "new unattended exec found"; exit 1; fi`.

I added the proposed check in the `installCheckPhase`.

Additionally I propose a more flexible path substitution for `exec` directives in eb0bf1f, which I tested on `x86_64-linux` and `x86_64-freebsd` (through `pkgsCross`). I am not sure if you like it because it involves a bit of sed magic, but I tried to structure it as clearly as possible.

I also noticed that `ucm2/sof-soundwire/sof-soundwire.conf` invokes `nhlt-dmic-info`, which is provided by `alsa-utils` and cannot be referred to by its store path without creating a circular dependency. De‐coupling `alsa-lib` from `alsa-ucm-conf` might be an interesting option, but would as far as I understand require either providing `ALSA_CONFIG_UCM2` through the environment or creating a wrapper package using `buildEnv`.
