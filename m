From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix darwin build
Date: Wed, 15 May 2024 16:39:24 +0000
Message-ID: <311148.c2113002970@nixpkgs.nixlore.dev>
In-Reply-To: <311148@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148#issuecomment-2113002970
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I access log history? I cannot find the initial error you got. I would like to help you.

I was looking at random package faliures from https://zh.fail/failed/all.html
And found `neverest`'s failure: https://hydra.nixos.org/build/259369057
I saw that there were some symbol-not-found errors, which usually mean that a later MacOS/Apple SDK version is required.
So I tried `apple_sdk_11_0` and opened this PR to see if OfBorg could build it. The many frameworks you were seeing earlier were probably uneeded, just wanted to check something.

I now think that not only does this need `apple_sdk_11_0` for the frameworks, but also for `stdenv` itself, which is why I've added `darwin.apple_sdk_11_0.callPackage`. Unfortunately, OfBorg is kind of slow with darwin builds, so I'm still waiting for the CI to see if it helped or not.

Though, if this fixes it then we'll need to do something about the fact that `pkgs/by-name` can't use anything other than the normal `callPackage`
