From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Sat, 29 Jun 2024 04:27:19 +0000
Message-ID: <318034.c2197895291@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2197895291
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Zig have it's own compiler backend for _C and C++_ though? I would be very surprised, to say the least, if they managed to rig up clang to a different backend or write their own C/C++ compiler,

Idk about C++ but there is Aro for C and I'm pretty sure that's been added into Zig itself.

> I do want to replace our current bootstrap tools set with just static binaries. I would hope after the FreeBSD native bootstrapped is upstreamed to maybe take a stab at at with Clang.

Sounds interesting, my idea with Zig bootstrapping is to use the static build of Zig. From there we could put together a minimal host tools environment inside of Nix without having to have what we currently have. If we're able to build just a minimal set of host tools which then could be used to build other things more complete then we could bootstrap more inside of the Nix store.
