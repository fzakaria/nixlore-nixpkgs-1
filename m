From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Wed, 07 May 2025 07:31:38 +0000
Message-ID: <403479.c2857425862@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#issuecomment-2857425862
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are these dependencies always required, or only if certain optional headers are included? If the latter, they shouldn't be propagated.

Only if  `epoxy/egl.h` is included (`libGL`) or `epoxy/glx.h` (`libX11`). ~~But it makes no sense to propagate `libX11` and not `libGL`, as we had it before?~~ Nvm i am blind again!

The reason this exploded on `qemu_xen` was the fact `sdl2-compat` no longer propagates `libGL`. Previously that propagation obscured the need for `libGL` for the `epoxy/egl.h`-includes. Looking at the darwin support, `glx`/`egl` seems very much optional if they are straight missing on darwin. 

We have ~220 direct users of `libepoxy`, some of them mass rebuilds. Checking all those for `epoxy/egl.h` will be tedious . Your point is valid though!
