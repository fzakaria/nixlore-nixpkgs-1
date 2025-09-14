From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 13:06:51 +0000
Message-ID: <398587.rc2347319003@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347249559@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347249559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347319003
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -118,8 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # almost cross-compiles, however fails with
>      # ** (process:9234): WARNING **: Failed to load shared library '/nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0' referenced by the typelib: /nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0: cannot open shared object file: No such file or directory
>      "-Ddocs=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> -    # We don't use firewalld in NixOS
> -    "-Dfirewalld_zone=false"

If you [search this word](https://gitlab.freedesktop.org/search?search=firewalld_zone&nav_source=navbar&project_id=411&group_id=1204&search_code=true&repository_ref=main), you can find that this only does 2 things:

1. install `$out/lib/firewalld/zones/nm-shared.xml`
2. possibly set default zone to `nm-shared` https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/main/src/core/devices/nm-device.c#L13316-13324

Since NetworkManager zones are essentially tied to firewalld zones, it won't have any effect if you don't have firewalld enabled.
