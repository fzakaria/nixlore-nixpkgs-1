From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] tor-browser: 14.5.2 -> 14.5.3
Date: Fri, 30 May 2025 21:04:02 +0000
Message-ID: <412454.r2882521832@nixpkgs.nixlore.dev>
In-Reply-To: <412454@nixpkgs.nixlore.dev>
References: <412454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412454#pullrequestreview-2882521832
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, but when I try to run it on NixOS 25.05 (**not** 24.11, which may be the reason), it segfaults:

```console
$ ./results/tor-browser-x86_64-linux/bin/tor-browser
/nix/store/aqnvlwm1kwh338wpspxizp102q7cw49c-gvfs-1.57.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_variant_builder_init_static
Failed to load module: /nix/store/aqnvlwm1kwh338wpspxizp102q7cw49c-gvfs-1.57.2/lib/gio/modules/libgvfsdbus.so
Exiting due to channel error.
Segmentation fault (core dumped)
```
