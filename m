From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 13:03:45 +0000
Message-ID: <267640.c1817503947@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817503947
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > troubleshooting documentation in the manual
> 
> Maybe migration documentation for migrating to `linux_testing` make sense, but general bcachefs troubleshooting documentation is way out of scope for this PR. I'm still confused on why though, especially since said migration documentation would basically just be to add `boot.kernelPackages = lib.mkForce pkgs.linuxPackages_testing` to the user's NixOS config.

To be clear, this is not about only this PR but any PR surrounding the bcachefs ecosystem.

Someone has to do the work to look through Reddit and what not to find out about classical issues when moving from 6.4 tree to 6.7-rc1 in terms of surprises, one of them is for example the bcachefs-tools version, others are the multi-disk mounting, others are scripted initrd vs systemd stage 1, I could continue like this for a while. There are many reasons for this to go wrong.
