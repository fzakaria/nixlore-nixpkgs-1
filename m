From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Mon, 11 Mar 2024 12:38:41 +0000
Message-ID: <272784.c1988347066@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1988347066
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge hmm I even haven't tried that. I guess this is a tree-wide change, so it would be much more difficult to apply it as an overlay?
For example, I just tried what you suggested, and got this
```
evaluation aborted with the following error message: 'Function called without required argument "addDriverRunpath" at /nix/store/zafmv50n5r12j0v3cpazsmj2s7v8f5wc-source/pkgs/development/cuda-modules/cuda/overrides.nix:1'
```
So `nixos-23.11` is not compatible with this https://github.com/NixOS/nixpkgs/commit/cfa07014b6af63298365329c8ffc2a132941d985. Ofc I could bisect and try to find some point in unstable's history that will work but it's just much simpler to take this PR as a patch for now.
