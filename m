From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Thu, 17 Apr 2025 17:02:03 +0000
Message-ID: <398355.c2813565424@nixpkgs.nixlore.dev>
In-Reply-To: <398355@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#issuecomment-2813565424
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage now that we remembered https://github.com/NixOS/nixpkgs/pull/334340/files, could you please rewrite the commit message to cite the previous commit and to explain that we're making the decision to eager-load the module for all users of the open driver because otherwise we (evidently) still get confused by the error on headless configurations. If we encounter ordering issues again (loading nvidia-uvm too early) we follow up by rolling out a more granular solution. One way to achieve that might be to go forward refactoring `hardware.nvidia` and disentangling it from `services.xserver`
