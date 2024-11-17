From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: drop unused args, refactor darwin sdks
Date: Sun, 17 Nov 2024 11:09:59 +0000
Message-ID: <349052.c2481188135@nixpkgs.nixlore.dev>
In-Reply-To: <349052@nixpkgs.nixlore.dev>
References: <349052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2481188135
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow response. The changes look correct to me, although I haven’t checked the source code extensively to determine that the macOS 12 SDK is optimal for compatibility and functionality (but if it builds and runs, then it should be fine, and any further refinements can wait).

> Does the new `apple-sdk` pattern allow building Xcode projects, or is that still not possible?
> 
> * If _it is_ possible, can you point me to a resource?
> * If _it is not_ possible, will it be possible in the future?

I’d suggest reading the [Darwin section](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin) of the Nixpkgs manual (note: this is for unstable which will change a few things there soon, since the 24.11 manual isn’t on the site yet). We do have `xcbuild` packaged, although as it is sadly unmaintained upstream it cannot support some of the newer features of Xcode projects. But in general it’s a lot easier to build macOS GUI applications now, and hopefully it’ll continue to get better with developments like @viraptor’s [`ibtool` work](https://discourse.nixos.org/t/ibtool-replacement/55397)!
