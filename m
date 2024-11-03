From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In package `libfprint-2-tod1-broadcom`, `update-fw.py` is broken due to `glib` > `gobject-introspection` breaking change
Date: Sun, 03 Nov 2024 17:21:03 +0000
Message-ID: <343134.c2453502399@nixpkgs.nixlore.dev>
In-Reply-To: <343134@nixpkgs.nixlore.dev>
References: <343134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343134#issuecomment-2453502399
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this HW

You can wrap it by installing the script in to `$out/bin` (Preferably with a more descriptive name)

Adding `wrapGAppsNoGuiHook` and `python3Packages.wrapPython` to `nativeBuildInputs`
Adding `glib` to `buildInputs`
`dontWrapGApps = true`
Using the `preFixup` and `postFixup` from this example For how to wrap it see https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/networkd-dispatcher/default.nix
