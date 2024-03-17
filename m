From: "PgBiel" <PgBiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 17 Mar 2024 00:19:21 +0000
Message-ID: <284010.c2002201188@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2002201188
X-GitHub-Login: PgBiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of note, now that I've managed to compile Zed, I've been getting this error when trying to start it up (appears to be due to https://github.com/zed-industries/zed/pull/8314):

```rs
thread 'main' panicked at crates/gpui/src/platform/linux/wayland/client.rs:100:49:
called `Result::unwrap()` on an `Err` value: NoWaylandLib
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I've managed to fix it by following the instructions here (in particular, updating `LD_LIBRARY_PATH`): https://github.com/emilk/egui/discussions/1587#discussioncomment-2698797

So, it's possible that we will need to update the `patchelf` line to also include `wayland` (that was enough when testing with `LD_LIBRARY_PATH`). There seems to be some precedent here: https://github.com/NixOS/nixpkgs/blob/517ad046291c38eea60f63fd912b96f95285d27c/pkgs/applications/misc/pw-viz/default.nix#L52
