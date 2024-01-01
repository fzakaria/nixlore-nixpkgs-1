From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] nixos/release: drop i686-linux support
Date: Mon, 01 Jan 2024 18:27:47 +0000
Message-ID: <266164.c1873429644@nixpkgs.nixlore.dev>
In-Reply-To: <266164@nixpkgs.nixlore.dev>
References: <266164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266164#issuecomment-1873429644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our [RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-3-1) says that stdenv for i686 should be a channel blocker.  That sounds fine to me, as we still want to keep building packages like wine or steam anyway.  But to keep the promise, we'd need to amend the channel blocking set. 

- `tested` in nixos/release-combined.nix
  EDIT: added i686 mesa in there within this PR.
- and perhaps also `unstable` in pkgs/top-level/release.nix &ndash; otherwise I don't think this promise was (and will be) kept for the `nixpkgs-unstable` channel
