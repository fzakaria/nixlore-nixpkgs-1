From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 31 Jul 2025 16:24:52 +0000
Message-ID: <406568.c3140580604@nixpkgs.nixlore.dev>
In-Reply-To: <406568@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#issuecomment-3140580604
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you tell we’re not running the tests in any CI ;)

That failure makes sense — that attribute is only available from 11.4 and on. Truly everything prior should be removed at this point.

Although, Jetson devices (special aarch64-linux) don’t get that until 11.8, unless you use JetPack NixOS, which repackages Debian installers for 11.4 to get those attributes.

Hmmm.

It’s probably fine to remove everything before 11.8 from an in-tree perspective, I’ll try to do that when I get some time.
