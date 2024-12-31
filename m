From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing dialog in GNOME's Image Viewer crashes
Date: Tue, 31 Dec 2024 15:52:09 +0000
Message-ID: <369463.c2566551980@nixpkgs.nixlore.dev>
In-Reply-To: <369463@nixpkgs.nixlore.dev>
References: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2566551980
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Unfortunately, the `gtk4` symbols we care about the most were not loaded. That is weird, when `glib` got loaded correctly. Might be a bug or something.

You should be able to get them load manually as follows before running `gdb`:

Get the `debug` output of the `gtk4` package from the commit of Nixpkgs matching your system and add it to the `NIX_DEBUG_INFO_DIRS` environment variable:

```
export NIX_DEBUG_INFO_DIRS=$(nix-build path/to/nixpkgs -A gtk4.debug)/lib/debug:$NIX_DEBUG_INFO_DIRS
```

Please make sure the GTK derivation matches the one one your system – `nix-build path/to/nixpkgs -A gtk4` should output the path mentioned in the trace (`/nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib`).
