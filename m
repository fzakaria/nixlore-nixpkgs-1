From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Mon, 07 Apr 2025 11:58:14 +0000
Message-ID: <393651.c2783085915@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2783085915
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ultimately the culprit is in the function https://code.videolan.org/videolan/vlc/-/blob/3.0.21/src/modules/bank.c?ref_type=tags#L468 where the plugins are loaded in file system iteration order and then written out to the cache file in the same order. I have attempted to solve this by sorting the plugin list by path prior to the `CacheSave` call, but unfortunately that leads to a segmentation fault.

Could we create an upstream issue to track this possible improvement?

> kindly checkout the changes on the package

Until this can be fixed in a patch I think [#396799](https://github.com/NixOS/nixpkgs/pull/396799) may make sense - it'd be nice to be able to link to that upstream issue so it's more obvious that that code can be removed once that issue is solved upstream.
