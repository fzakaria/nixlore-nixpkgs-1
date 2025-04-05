From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Sat, 05 Apr 2025 10:49:35 +0000
Message-ID: <393651.c2780656747@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2780656747
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had already debugged the issue, and ultimately the culprit is in the function https://code.videolan.org/videolan/vlc/-/blob/3.0.21/src/modules/bank.c?ref_type=tags#L468 where the plugins are loaded in file system iteration order and then written out to the cache file in the same order. I have attempted to solve this by sorting the plugin list by path prior to the CacheSave call, but unfortunately that leads to a segmentation fault.

Hmmmm. I just started building it though. I will check it out and let you know
