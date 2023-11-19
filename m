From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Sun, 19 Nov 2023 20:13:49 +0000
Message-ID: <263863.c1817964792@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1817964792
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pluiedev does this help? `rm -rf ~/.config/1Password/Partitions/1password/GPUCache`

I really doubt it, since I ended up narrowing it down to an Electron/Chromium issue where, on GTK3 with the Wayland IM module, it would crash due to a null pointer dereference. [The bug over in Chromium but this is honestly a GTK3 bug more than anything](https://bugs.chromium.org/p/chromium/issues/detail?id=1499226)
