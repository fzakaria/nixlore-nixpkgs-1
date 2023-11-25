From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Sat, 25 Nov 2023 19:55:37 +0000
Message-ID: <269639.c1826408542@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1826408542
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand the TensorRT changes. It looks to be mostly just refactoring in extension.nix, but I see generic.nix now has an enable flag argument. What happens when that is set to false?

Ok so I did it super-dirty just to get the eval fixed and nixpkgs-review running, but basically what happens here is that unless `enable` is true, the package gets `meta.broken` set and all of its dependencies are actually discarded so that they're never evaluated.

It's ugly, it's wrong, it's an overkill, and we have better prospects with the refactoring being worked on in https://github.com/NixOS/nixpkgs/pull/256324. And we haven't settled on the convention of either leaving out the unsupported attributes, or marking them "broken": https://github.com/NixOS/nixpkgs/issues/266475.
