From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Tue, 18 Mar 2025 02:13:57 +0000
Message-ID: <390192.c2731406087@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2731406087
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my thoughts/questions so far:

1) @eclairevoyant 's cross-compile snippet would make a good `nixpkgs.lib` function, or maybe an attribute under `stdenv`
2) Is there anything that can be done with `requiredSystemFeatures`to improve the current behavior of `mixRelease`?  I didn't immediately see anything in the manual that would allow you to specify in there that the build is NOT occurring under emulation, and anyway I don't think what I want to do is disable building under emulation - I just want to provide a better warning if you attempt to build under emulation without the correct flags.  The current way this fails is to just hit an unsupported instruction or whatever in emulation causing QEMU to SEGFAULT, which is pretty opaque and non-ideal IMO... Would adding a `enableBuildingUnderEmulation ? true` argument which can flip this flag on by default but allow users to turn it off if they know they won't be running under emulation be a better solution?  I could add a comment explaining this situation similar to the existing `erlangDeterministicBuilds` argument.  The other thing is that whether or not this _actually_ slows builds down is speculative on my part, we could also just make this a default flag because it makes the build more robust to the types of environments nix may try to execute it in and let users who really care `override` it out.
