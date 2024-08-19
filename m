From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 19 Aug 2024 00:26:52 +0000
Message-ID: <333546.c2295458704@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2295458704
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize that I haven't had time to look much at this (moving this month and I'm relative novice anyway), but just wanted to mention my experience adapting my beloved `Notational Velocity.app` to build with nix recently. I had no luck using `xcbuild` in spite of days of attempts, inconsistent errors similar to what you mention above. I eventually just exported the build log when building with xcode (something like `xcodebuild clean; xcodebuild -configuration Deployment build |& tee xcbuild.log`) and used this to find the actual `clang` calls that were beneath the XCode magic and eventually got this to compile.

Not sure if that is applicable given the swift and swiftmodule issues noted above, but can't hurt to mention the (painstaking) approach that eventually worked for me.

https://github.com/n8henrie/nv/blob/master/default.nix
