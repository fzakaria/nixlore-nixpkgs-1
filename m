From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 14 Oct 2025 12:48:52 +0000
Message-ID: <421549.c3401645913@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3401645913
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's https://github.com/NixOS/nixpkgs/pull/387785 which allowed for maintaining the ovmf submodule.

From what I can tell, reverting this in time for 25.11 sounds unlikely because the window for breaking changes to non-release critical packages has already closed (see #443568).

The best hope of reimplementing the ovmf submodule would be in 26.05. In the meantime, until the 26.05 branch-off (scheduled for November 14th), you can try running your NixOS config with a fork of nixpkgs with the previously mentioned PR in it.

Another workaround would be to create your own libvirt derivation, which starts with the original libvirt package's contents and then adds the firmware JSONs you want.
