From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Wed, 26 Mar 2025 20:59:20 +0000
Message-ID: <392992.c2755734598@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2755734598
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh shoot. Not immediately. I had tested mumble with the new poco version successfully on macOS, and on linux with an x-forward, but that doesn't say much.

The log output 'Database: Failed initialization' does point to poco, as that provides a sqlite (and other dbs) wrapper - so it is quite plausible that mumble uses that.

However, the output before that:

```log
QSqlDatabase: QSQLITE driver not loaded
QSqlDatabase: available drivers: 
```

Points to qt, which I think I did not touch with my pull request?

Not sure how I can replicate this, as I only have headless VMs which I do x-forwarding from, which apparently doesn't trigger the bug?

@toastal  Perhaps running mumble under `strace` could provide some insight if there is anything missing? Something like:

```shell
$ strace -e trace=open,openat,openat2,creat mumble
```

Also, just to be sure, your derivation should be `/nix/store/zngw5kg8jav89mgq7z9bvjf472s5pq0i-mumble-1.5.735/bin/mumble` right? (Just to make sure I'm not looking at the wrong version)
