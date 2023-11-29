From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add option to boot from systemd-stub
Date: Wed, 29 Nov 2023 20:24:18 +0000
Message-ID: <265273.c1832647853@nixpkgs.nixlore.dev>
In-Reply-To: <265273@nixpkgs.nixlore.dev>
References: <265273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265273#issuecomment-1832647853
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, before getting too far with this, we might want to consider how it relates to https://github.com/systemd/systemd/pull/27358, https://github.com/systemd/systemd/pull/28057, and to a lesser extent https://github.com/systemd/systemd/pull/28070.

With these, we can separate the cmdline from the stub-ified kernel+initrd (and with https://github.com/systemd/systemd/pull/28070 we can even separate the initrd) as long as we use Type 1 entries. I am sort of wondering how to ensure that a cmdline addon is only used with the right kernel+initrd, since a given generation should only boot the right ones (I am thinking forward about how to sign this stuff for secure boot). I think it would suffice to just have the initrd contain a file that lists the output paths of the initrd and kernel in the nix store, and to also have those paths in a cmdline parameter. Then initrd just has to check that the contents of that file match the cmdline, and abort otherwise.
