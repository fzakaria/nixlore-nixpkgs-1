From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 21 May 2024 22:47:24 +0000
Message-ID: <313440.c2123555462@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2123555462
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been testing this for a bit now and I haven't seen any of the cursed XWayland flicking anymore with Plasma 6. It has always been showing up a bit sporadic, so it could also be coincidental -- not sure if the corresponding XWayland patch is even merged yet (in nixpkgs), but I remain hopeful.

> (Before this gets merged, I would be interested in trying it out. Is there any chance you could tell me what to set as the value for `hardware.nvidia.package` once I've added the branch to my flake inputs? 😅 )

```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
```

Note that you'll probably end up compiling a looot of stuff locally if you directly use this branch, since it is based on a rather recent commit. I'd recommend cloning `nixpkgs` locally and then rebasing the 3 commits here onto i.e. `nixos-unstable` so that the majority of packages come from cache.
