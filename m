From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 23:54:22 +0000
Message-ID: <385143.c2691734824@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2691734824
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will call it here: that will unexpectedly break your setup and the example alone is already enough: What if matrix-synapse has an update that changes the module in a backwards incompatible way? Then unexpected things happen.

It only breaks if you use the matrix-synapse from the desync in an overlay _and_ matrix-synapse stops building _and_ there is a backward-incompatible change _exactly_ at that time. A backward-incompatible change that I'd expect has probably never happened yet in the time desyncs will usually live, ie. 14 days by default. For a module to be incompatible with a package 14 days old, it needs to be very seriously unstable.

The only case I could think of would be a program completely changed its configuration, and the derivation has been updated alongside the module, to keep things working. This would happen only with pretty unstable packages, that I'd expect would also break in other ways relatively regularly.

Also, and more importantly, if I had handled that issue manually, I would do exactly what desyncs do: use a a-few-days-old version of matrix-synapse until the rest is fixed, so that I could get the security fixes that land on nixpkgs — the gain/risk ratio is clearly beneficial IMO.

If you really fear the module being incompatible with the desync's packages, then you can also disable the matrix-synapse module from the outer nixpkgs, and import it from the desync's path instead. TBH I personally don't see the point, but you can. Do you want to update the example to give that example? (Disclaimer: I did test on my servers with exactly matrix-synapse and home-assistant, a scheme with a disabledModule would be untested from my end)

Or maybe do you want to add a scary paragraph somewhere in the documentation? If so I would likely be unable to write a good one myself (because I don't really believe in that fear), but I'll be happy to use one you'd write!
