From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 12 Jun 2024 12:50:39 +0000
Message-ID: <319126.r2112926048@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#pullrequestreview-2112926048
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Replying to @uninsane from https://github.com/NixOS/nixpkgs/pull/276539#issuecomment-2161531679 :

> see https://github.com/NixOS/nixpkgs/pull/319126 which is working for me on actual hardware (x86_64 laptop, aarch64 pinephone, armv7 chromebook). i tried to run the nix tests with nix-build -A nixosTests.systemd-initrd-luks-unl0kr, but nix says i need a builder with the kvm feature for that. pretty low on my own priorities to figure that one out and show that it works in a virtual environment when i already have it working on the device in my hand...

Glad to hear this is working on real hardware, and sorry I've not been proactive in doing this update.

One of the ways NixOS maintenance scales to its high packages-per-maintainer ratio is via its automated integration tests. It would be a step backwards in that dimension if we were to merge a PR that broke such a test. At the same time, I understand that having stale packages is itself not ideal.

I realise this puts us in a tricky spot. I'm no longer a user of unl0kr, but I see I'm the only maintainer. That's not good either! :)

Is there anyone willing to be a maintainer for unl0kr (package, module, and test)?

It'd be really great to us work with upstream to figure out why this test is failing. https://github.com/NixOS/nixpkgs/pull/276539#issuecomment-2051224051 was my past attempt, which isolated it to the 2.0.2 -> 2.0.3 upgrade. Maybe some git bisecting could find the commit that causes the test to break?
