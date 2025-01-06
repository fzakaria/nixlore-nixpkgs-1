From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 12:58:13 +0000
Message-ID: <371242.c2573060772@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2573060772
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Correct me if I'm wrong, but isn't x86_64-darwin dying out anyways?
> 
> The last Mac models with Intel CPUs were released in 2020 (running on 10th gen Intel CPUs), about half a year before the release of the M1. macOS 17 (scheduled for end of 2026) is rumored to be the first macOS without Intel support, in which case, considering the current scheme of macOS versions we support, nixpkgs would likely support x86_64-darwin until end of 2032.

We’re realigning the support window to match Apple’s. The plan after https://github.com/NixOS/nixpkgs/pull/352129 is to go to 11.3 for 25.05 and 14.4 for 25.11. If macOS 17 is the last version to support Intel hardware, then that would make 28.05 the last release to support x86_64-darwin on Intel hardware. 

However, if Rosetta 2 is dropped, it’s likely that x86_64-darwin won’t be cached. ~~Most~~ All of the builders today are aarch64-darwin, and x86_64-darwin packages are built using Rosetta 2. Whether that results in x86_64-darwin being dropped sooner (before 28.05), I don’t know.

Personally, given past transitions, I expect Rosetta 2 to remain supported for one release after Intel hardware support is dropped. That’s going to suck for applications stuck on Intel, but it’s not like that stopped Apple from killing 32-bit support. (RIP my Steam library. Again.)
