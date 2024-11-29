From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 21:03:48 +0000
Message-ID: <359918.c2508662655@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2508662655
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the key is that whatever we do should be mostly API compatible, and also backwards compatible with spitting out an Android SDK path other things can use.

And, yeah, regarding androidenv: what we had before was some gnarly XSLT code to restructure the repo XMLs into the right format. Fixing that for work is when I started maintaining it. The newer repo.json format came out of that and was an improvement, but the Nix recipes for (e.g.) the NDK still need to be updated if something breaks.

Those two things are the primary maintenance burden, although we have been happily using androidenv for several years at work (which the original improvements came out of)!
