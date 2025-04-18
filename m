From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edgetx: 2.7.2 -> 2.11.0-rc3, expand build for all targets
Date: Fri, 18 Apr 2025 06:06:45 +0000
Message-ID: <398715.c2814626982@nixpkgs.nixlore.dev>
In-Reply-To: <398715@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715#issuecomment-2814626982
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started on it a while ago but stopped due to the complexity of the build process.

@lopsided98 Thanks! Frankly I think upstream doesn't hold Cmake right - the build process is insane. In an unnecessary and overly tedious kind of way. The only other repo that has `edgetx-companion` built from source is AUR and it basically vendors the same insane bash loop [here](https://git.lod.sh/PKGBUILDs/edgetx-companion/src/branch/master/PKGBUILD) with sourcing `build-common.sh`. Funnily enough, that's the exact solution I independently cooked up here.

In the light of all this I hope we can possibly work with upstream in the future to improve their packaging mess. There's simply no good reason any sane Cmake project has to be built this way.

Also wanted to get some quick pointers. Do you think it'd worthwhile to also maintain a build of firmwares as a separate derivation, or should we stop at packaging just the companion app? There doesn't seem to be a ton of benefits to it, but I'm open to suggestions.
