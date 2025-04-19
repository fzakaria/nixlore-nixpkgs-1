From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sat, 19 Apr 2025 16:10:57 +0000
Message-ID: <399984.c2816767423@nixpkgs.nixlore.dev>
In-Reply-To: <399984@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#issuecomment-2816767423
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DarkKirb vgmstream supports audio formats from video games based on two different versions of CELT (I presume they're not compatible with each other, otherwise they would just use the latest version). vgmstream's build system only enables the CELT stuff if **both** CELT 0.6.1 and CELT 0.11.0 are provided, so by removing CELT 0.6.1, you've effectively disabled CELT in vgmstream (see https://github.com/vgmstream/vgmstream/blob/master/cmake/dependencies/celt.cmake).

If CELT 0.6.1 fails to build on aarch64-linux, then both CELT libraries ought to be disabled on that platform (by not setting the `CELT_*_PATH` variables).
