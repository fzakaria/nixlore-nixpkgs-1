From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Mon, 29 Apr 2024 20:55:33 +0000
Message-ID: <307268.c2083646619@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2083646619
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally don't get the need of pinning it this way

This is to keep the [`.override` interface](https://nixos.org/manual/nixpkgs/stable/#sec-pkg-override) uniform and predicatble.

"Why a uniform `.override` interface is useful?"
Because a uniform `.override` interface is easier to override, facilitating the use of [overlays](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-definition) and other methods of customization.

You can look at the Nixpkgs Manual for some interesting examples and concepts:

https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives
https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-mpi
https://nixos.org/manual/nixpkgs/stable/#usage-1-pkgs.zlib.override

And a code that overrides `zig = prev.zig_0_11;` is way cleaner than `zig_0_9 = prev.zig_0_11;`

> , and it makes the version used less obvious.

How exactly? The version is clearly stated at all-packages.nix.

> As you have stated it is often not the case that the latest zig version works for all packages (right?)

Yes. Zig makes some breaking changes in versions before 1.0, and sometimes the upstream developer did not update his code yet.

Because of it, we had that unwritten rule [I wrote above](https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2081442441).

> Also people are less likely to override it (for what?), unlike other runtime dependencies

I don't think it is a sufficient reason to reject this patch.
The "less likely" people that want to override it will have an annoyance to deal, and well, _rejecting minorities' concerns_ is not a nice thing.
