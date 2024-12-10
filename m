From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 10 Dec 2024 18:06:09 +0000
Message-ID: <363887.c2532491027@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-2532491027
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like a config issue. https://forums.virtualbox.org/viewtopic.php?t=111681 https://forums.virtualbox.org/viewtopic.php?t=34880

Thanks for the feedback! Yeah, I considered that as well, however it is not enabled in the config explicitly (but implicitly). So module `kvm_intel` is enabled, however this is true for 6.11 and 6.12 and only the latter breaks VirtualBox. 

The proposed fix `modprobe -r kvm_intel` does indeed work for 6.12, but it still seems like a bug as KVM and VirtualBox should be able to coexist. And as mentioned a few times, 6.11 does not need this (and `kvm_intel` is loaded).
