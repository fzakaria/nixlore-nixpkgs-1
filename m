From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no tag 24.11
Date: Mon, 06 Jan 2025 22:33:38 +0000
Message-ID: <365885.c2574043437@nixpkgs.nixlore.dev>
In-Reply-To: <365885@nixpkgs.nixlore.dev>
References: <365885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365885#issuecomment-2574043437
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a significant change relative previous usage.

For flake inputs, a version was referenced simply by the release: 
>  { inputs = { nixpkgs.url = "github:nixos/nixpkgs/24.05"; ... }; }

It's not clear to me from the discussion above if the intention is that we should switch the nomenclature to

> { inputs = { nixpkgs.url = "github:nixos/nixpkgs/branch-off-24.11"; } }

or to 

> { inputs = { nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11"; } }

The latter is confusing if the user is using nix on a non-nixos system, and the former is ... odd. In either case, I would suggest adding this to the release notes and also to flake documentation.
