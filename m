From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-darwin NixOS Test Driver VM with graphical interface hangs on network access
Date: Tue, 30 Jun 2026 16:28:28 +0000
Message-ID: <391833.c4845740443@nixpkgs.nixlore.dev>
In-Reply-To: <391833@nixpkgs.nixlore.dev>
References: <391833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391833#issuecomment-4845740443
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't got any further, but want to note: I've seen the default SLiRP networking behave inconsistently on Linux as well. My hypothesis: depending on system load the netdev can take a long time to come up, significantly delaying `network.target`. This has been a source of test flakiness.

In my case--just running VM tests--I always set `virtualisation.restrictNetwork = true` anyway, so I've just completely disabled this device with `virtualisation.qemu.networkingOptions = lib.mkIf virtualisation.restrictNetwork (lib.mkForce [ ])`. All my tests have been running fine for the past couple weeks like this, and it's also solved the above issue for running on MacOS. I wonder if there would be any benefit to adding `restrictNetwork = true` as a default for VMs in the test driver? I imagine the vast majority of tests do not interact w/ the host network @tfc
