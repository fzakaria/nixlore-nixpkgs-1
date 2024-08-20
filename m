From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 23:22:11 +0000
Message-ID: <324911.c2299919574@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299919574
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  ERROR: could not insert 'xenfs': No such device

This error is typical when the dom0 kernel is not booted under the Xen hypervisor, so I suspect the bootloader configuration for legacy boot is not generating Xen entries.

When I originally tried to get Xen running on NixOS (with the original code which only supported 4.15) I never did get this working. It must have worked in legacy boot mode at some point, but I agree with @emilazy - unless there is some use case we are missing, EFI boot seems to be the best way forward to keep this maintainable & I also suspect use cases for legacy booting Xen hosts are fewer and fewer.

I don't think that solving for legacy boot would be something to block the PR over - and GRUB support could be reintroduced properly in a separate PR with or without legacy boot support. I think the key thing here is getting something working on newer Xen versions which works on reasonably modern hardware. The existing module doesn't seem to achieve that, from my limited testing.
