From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 14:29:09 +0000
Message-ID: <282377.c1969107884@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969107884
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 and the others here: It seems WirePlumber 0.5 changes the wireplumber config location to `/etc/pipewire/wireplumber.conf`/`/etc/pipewire/wireplumber.conf.d` (see https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/locations.html#config-locations). https://github.com/NixOS/nixpkgs/pull/278760 seems related as the pre-release for 0.5, with which this should likely cause issues due to this PR.
Given the now seeming abundance of issues with this PR. What do you all think about reverting the PR ASAP to make things run smoothly again for everyone (although the is the risk of re-breaking the config of people who have already started switching to `configPackages`)? With the PR reverted I could then spend some more time to figure out how to get these changes in more cleanly and how to prepare for WirePlumber 0.5 using a config path in `/etc/pipewire`.
If you think the risk of re-breaking configs is too high, then I'll just make a follow-up PR for an `extraConfig` option for WirePlumber today and I'll try and figure out how to make the current setup work for when WirePlumber 0.5 lands and the paths change.
