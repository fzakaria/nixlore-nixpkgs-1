From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/qemu-common.nix: add i686-linux and support x86_64 outside x86_64
Date: Thu, 15 Aug 2024 01:20:08 +0000
Message-ID: <334064.c2290237252@nixpkgs.nixlore.dev>
In-Reply-To: <334064@nixpkgs.nixlore.dev>
References: <334064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334064#issuecomment-2290237252
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have any knowledge of why that one platform uses q35?

Via the blame, I found https://github.com/NixOS/nixpkgs/commit/e0fd1313108ba200669d3e4e6a84d63b84a72a5a. Which #180222 added that in. From @YorikSar:

> Mainly Internet research, trial and error. The q35 was suggested by @willcohen in https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150188226. Do you think we should document everything that happens in these parameters?

It seems from this, there might've been a case where `type=virt` caused issue with people on macOS on Apple's M1 chip and changing it to `type=q35` fixed that.
