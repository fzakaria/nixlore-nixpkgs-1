From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Mon, 26 Aug 2024 05:24:12 +0000
Message-ID: <300070.c2309343973@nixpkgs.nixlore.dev>
In-Reply-To: <300070@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#issuecomment-2309343973
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to `pkgs.qemu` / `pkgsStatic.qemu-user` have been merged. I'm now trying to get the changes to the modules in with #334859.

> I don't like how lib needs to be adjusted for this. That doesn't feel right to me. Why can't we use the regular emulator function on pkgsStatic?

Not sure it's meaningful, but I can now answer that question: Not all targets can have emulators from `pkgsStatic`. I don't think wine will ever work, e.g. So you need to decide somewhere, per target, whether to use the emulator from `pkgsStatic` or not. Adjusting lib for that is most natural, I think. (Though I did clean up that area a little.)
