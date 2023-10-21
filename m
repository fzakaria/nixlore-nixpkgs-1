From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add netdev bridge config section
Date: Sat, 21 Oct 2023 23:30:09 +0000
Message-ID: <261726.c1773945104@nixpkgs.nixlore.dev>
In-Reply-To: <261726@nixpkgs.nixlore.dev>
References: <261726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261726#issuecomment-1773945104
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you adjust the Bridge in the test [nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix) to use this configuration as well?

If I'm not mistaken, this test only uses VLANs for the setup of the test VMs. The networkd configuration itself inside the VM does not make use of VLANs.

> > The only value for which I did not add validation is `DefaultPVID`, since this accepts an integer in the range 1...4094 or the string "none". I did not find out how to do that kind of validation.
> 
> I'd suggest to add an `assertRangeOr` in [systemd-lib.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-lib.nix) which also accepts a different default value, in the spirit of [assertValuesSomeOfOr](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-lib.nix#L83).
> 
> I think this changes deserves a listing in the [changelog](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md#other-notable-changes-sec-release-2311-notable-changes) as well 🙂

Both suggestions sound good, I'll make that adjustment!
