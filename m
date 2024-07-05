From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Fri, 05 Jul 2024 22:14:55 +0000
Message-ID: <324614.c2211464798@nixpkgs.nixlore.dev>
In-Reply-To: <324614@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#issuecomment-2211464798
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "the config", the NixOS config? I think it already does that.

~~ah so `nixpkgs.hostPlatform.system = "x86_64-linux";` and `nixpkgs.hostPlatform = "x86_64-linux";` are equivalent, and i would also be able to pass `hostPlatform.system = "x86_64-linux"` instead the "short-handed"  `hostPlatform = "x86_64-linux"` ?~~

~~If so i missunderstood it before (so that i can pass both), and i would be then fine i guess, tho maybe a hint that its the same in the docs would be nice (tho i am not sure if the as-function.md is the right place, possibly not, maybe a ref in the link list would be nice if there is any doc how `*Platform` is specified).~~

~~With the config i meant in either `hardware-configuration.nix` or `configuration.nix`, like how `nixos-generate-config` does generate.~~

> , so I feel like rejecting it here would cause at least as much confusion.

~~it its the same, i totally agree that it should not be rejected when passing as argument to the function.~~

**edit:** okay i saw in the tests, that there is also a `*Platform.system = "<some system>";`, so i assume that it can both be used :slightly_smiling_face: Might have been better from my side to fully check the diff first and not stop after the markdown document.  So i guess the point is clear and fine for me
