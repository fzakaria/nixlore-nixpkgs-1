From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Wed, 19 Mar 2025 17:01:13 +0000
Message-ID: <332358.c2737409779@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2737409779
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the `NIX_LDFLAGS` feels like quite a dirty solution. It may however be a start towards a better solution?

Currently the patchPhase kills the LDFLAGS in the `Makefile`, so they have to be added back ~with the correct paths~. Otherwise the linker fails building the executable. Why that doesn't stop the build I have not checked.

Usually setting these paths would be a job for `pkg-config` - not sure how to do that from nixpkgs though. Failing that, it would be good not to hardcode the library names and stuff, but get that from the packages instead - but I also don't know how to do that. :)

The killed line in the makefile also sets some flags that don't quite make sense to me. Some of the libraries are linked with this pattern `-Wl,-load_hidden,dep/lib/libzstd.a`, which I think means that they should be linked, privately, i.e. not exposed to whoever loads the resulting library. If that is the case I don't get it, as this builds an executable anyway?

Also on startup, the binary complains about missing plugins and sends one off to some website - no Idea about that.
