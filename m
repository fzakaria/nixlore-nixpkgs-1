From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Fri, 08 Mar 2024 03:14:41 +0000
Message-ID: <294088.c1984970463@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-1984970463
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually buried in `dotnetCorePackages.dotnet_8.vmr`.  It's meant to eventually replace the higher level attributes which are currently binary blobs.

So `nix build nixpkgs#dotnetCorePackages.dotnet_8.vmr --argstr system x86_64-darwin`.

I have a build like that running now on an `aarch64-darwin` machine, and it's taking an extremely long time.  So I wouldn't recommend running it unless you have a native `x86_64-darwin` machine.  `aarch64-darwin` has been built a couple of times and took 45-55 minutes.

All of the darwin machines on https://hydra.nixos.org/machines list both architectures, so I'm guessing none of them are native x86_64.

What I'm worried about is that I have no idea how long it takes.  I know it's more than 4 hours, but it could be 8 or 24 or 72.  Would we even want something building on hydra if it takes _days_?  I'm also surprised that the perf hit is more than 4x, which makes me wonder if something else is going on.

I hope to have at least one data-point soon. :crossed_fingers:
