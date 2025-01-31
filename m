From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 08:05:33 +0000
Message-ID: <368739.c2626550912@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2626550912
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And my maximum is 190GiB or something. But yeah I have a lot of junk installed.

I have lived with NixOS on a 32GiB USB drive (this includes both /home and /nix etc.) too at some point… Before running out of warranty and replacing the HDD with a more reliable model.

High-end is not a single dimension. To a mediocre-or-better system, you can add RAM, you can add storage. OK, my laptop was high-end-ish a few years before I bought it used (the CPU model is like 15 years old now), so I could extend RAM to 32GiB, but a large SSD or HDD can be installed into a lot of hulls.

I wonder if its writing a transaction tried to overwrite too many blocks so that CoW filled up the space. Or maybe it was write-ahead log that got big?

Anyway, I guess grow/GC/balance/shrink cycle could help you now. But yes, it's annoying, no contest on that.
