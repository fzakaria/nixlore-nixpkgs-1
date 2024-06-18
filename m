From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 18 Jun 2024 16:52:34 +0000
Message-ID: <294314.c2176556446@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#issuecomment-2176556446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I am trying but they took too long when they "work"!
> 
> > vm-test-run-installer-clevis-bcachefs> target: Guest root shell did not produce any data yet...
> > vm-test-run-installer-clevis-bcachefs> target:   To debug, enter the VM and run 'systemctl status backdoor.service'.

Also ofborg prints these lines over and over again. They are printed by this code:

https://github.com/NixOS/nixpkgs/blob/3b97a2e9ba4dd6abb8dc624941220a40d12ebe64/nixos/lib/test-driver/test_driver/machine.py#L829-L834

If I understand this correctly, it means that the (Nix)OS that the `nixosTests.installer` test tried to install on the VM failed to boot. This is a severe regression and we can't allow that. I'm ccing @K900 which edited this test extensively (according to `git blame`) and might be able to help..
