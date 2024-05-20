From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Mon, 20 May 2024 11:09:06 +0000
Message-ID: <312811.r2065957836@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#pullrequestreview-2065957836
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've some general comments left, in the line of "are we solving the right problem":

1. It seems that patching `Makefile`s takes approximately the same amount of code as shipping our own ad hoc `CMakeLists.txt` would have...
2. It seems that upstream does not distribute shared libraries, so it feels kind of arbitrary that MangoHUD should use it as one.
3. Further on MangoHUD, these probably should be in `buildInputs`: https://github.com/NixOS/nixpkgs/blob/dbeb624729a7c6308d6a945b0a1fbafd001c2813/pkgs/tools/graphics/mangohud/default.nix#L190-L194

That said, if you @aidalgol are convinced this is the way to address your use-case, I'll merge

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
