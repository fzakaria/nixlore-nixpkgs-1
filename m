From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xanmod_stable fails to build with ZFS support.
Date: Thu, 05 Sep 2024 14:38:11 +0000
Message-ID: <338764.c2331863314@nixpkgs.nixlore.dev>
In-Reply-To: <338764@nixpkgs.nixlore.dev>
References: <338764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338764#issuecomment-2331863314
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d be mostly fine with making the filter customizable. It’s easier (but still a bit of work) now that it’s actually dynamic rather than static. However, in general I don’t think using `zfs.latestCompatibleLinuxPackages` is a good idea, since your Kernel version can go backwards. IMO it’s better to specify the Kernel version and variant explicitly in your own config (or at least some amount of `assert`s).
