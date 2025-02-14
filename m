From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: make eval for non-native platforms less incorrect
Date: Fri, 14 Feb 2025 15:43:00 +0000
Message-ID: <378922.c2659662199@nixpkgs.nixlore.dev>
In-Reply-To: <378922@nixpkgs.nixlore.dev>
References: <378922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378922#issuecomment-2659662199
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you point me to where that happens? I can't find it.

Hm sure, I can try. If you want me to go into more detail, let me know.

https://github.com/NixOS/nixpkgs/blob/05397ad81e567553c7abde2b1238d3f07c17269f/ci/eval/default.nix#L91-L102

calls

https://github.com/NixOS/nixpkgs/blob/66aea4c4e5762ba0e46907059f25630e1ae98f69/pkgs/top-level/release-attrpaths-parallel.nix#L19-L22

which in turn calls 

https://github.com/NixOS/nixpkgs/blob/05397ad81e567553c7abde2b1238d3f07c17269f/pkgs/top-level/release-outpaths.nix#L21-L25

`--arg systems "[ \"$system\" ]"` becomes `supportedSystems` passed to `pkgs/top-level/release.nix`.

https://github.com/NixOS/nixpkgs/blob/66aea4c4e5762ba0e46907059f25630e1ae98f69/pkgs/top-level/release.nix#L12-L15

and there `system` defaults to `builtins.currentSystem`.

Even if multiple `supportedSystems` are passed to `pkgs/top-level/release.nix`, only a single `pkgs` is instantiated for `system` because of performance reasons.

https://github.com/NixOS/nixpkgs/blob/66aea4c4e5762ba0e46907059f25630e1ae98f69/pkgs/top-level/release.nix#L61-L65

https://github.com/NixOS/nixpkgs/blob/66aea4c4e5762ba0e46907059f25630e1ae98f69/pkgs/top-level/release-lib.nix#L40

`pkgs/top-level/release.nix` itself solves the `pkgs.hostPlatform` conditionals based on the passed `system` and then queries the available platforms for the resulting attribute path.

Changing `system ? builtins.currentSystem` to `system ? lib.head supportedSystems` may seem like an easy alternative fix to this PR here, but is brittle in its own ways.

We could also modify the chain of imports to pass `system` from start to end and add that, instead of `systems`.

But then that doesn't fix the impure test I mentioned in my commit and opening comment.
