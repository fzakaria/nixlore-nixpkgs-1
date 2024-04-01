From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Off-grid nixpkgs feature
Date: Mon, 01 Apr 2024 15:29:06 +0000
Message-ID: <300669.c2029976167@nixpkgs.nixlore.dev>
In-Reply-To: <300669@nixpkgs.nixlore.dev>
References: <300669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300669#issuecomment-2029976167
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently discovered that @pete3n had typed up some notes (+other links) on this here:

- https://gist.github.com/pete3n/96a2ca4fecfe4a5c669f9580c306b80f

What you are going to require is a CI pipeline (which has access to the internet to pull down sources) that takes your [flake-based] system configurations and places the prebuilt derivations in your own self-hosted binary cache which your other machines pull down from. This pipeline would run every time there's a `nix flake update` to a new `nixpkgs` ref.

There's [several options for serving the cache](https://nixos.wiki/wiki/Binary_Cache) but personally, I like using `attic` for this:

- https://github.com/zhaofengli/attic/

I have a feature request for guidance on a full cache without internet here: https://github.com/zhaofengli/attic/issues/82
