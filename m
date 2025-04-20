From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 20 Apr 2025 17:23:14 +0000
Message-ID: <367370.c2817263518@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2817263518
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also `fwMark` option is broken with `networkd`: type mismatch.

@jpathy Please open a separate issue for this.

---

> Finally, I re-enabled ipv6 and put the build back on the master branch: this one appears to be working, so I surmise something is going wrong when ipv6 is disabled.

@pwaller I'm unable to reproduce this for now. Can you reproduce this with a NixOS test? You can start with `nixos/tests/wireguard/networkd.nix` and modify it to match your IPv6 configuration. You can run that test with `nix build .#nixosTests.wireguard.wireguard-networkd-linux-latest`.
