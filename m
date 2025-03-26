From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Mar 2025 21:36:54 +0000
Message-ID: <385143.c2755800861@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2755800861
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I just moved my cups to a desync'd container to work around https://github.com/NixOS/nixpkgs/pull/391529 that's been failing for almost a week; and it seems to be working fine :tada: I just had to adjust a bit the example for it to actually work :smile: 

Edit: I was a bit optimistic. I'll actually need to fix this PR: when trying to desync an unfree package in a container, literally all upgrade-desync calls will fail unless allowUnfree is set on the overall nixpkgs eval too. Then, the desync file written will be in /nix/var/nix instead of /nix/store, which is definitely wrong. I'll need to fix this up before we can land.

Issue TL;DR for myself when I come back to it: trying to nixos-upgrade-desync when the desync already fails will lead to a desync path badly set to /nix/var/nix instead of the readlink'd path
