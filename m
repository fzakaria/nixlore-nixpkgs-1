From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inshellisense
Date: Wed, 15 Jan 2025 14:33:21 +0000
Message-ID: <373999.c2593023007@nixpkgs.nixlore.dev>
In-Reply-To: <373999@nixpkgs.nixlore.dev>
References: <373999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373999#issuecomment-2593023007
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's awesome! Glad we can have you onboard.

What you can try is running `nix build github:nixos/nixpkgs#inshellisense` to test what the latest version on nixpkgs's master branch's status is.

Alternatively for the unstable you can run `nix build github:nixos/nixpkgs?ref=nixpkgs-unstable#inshellisense` or `nix build github:nixos/nixpkgs?ref=nixos-unstable` depending on the version of unstable you're using.

I've been unable to reproduce this specific build failure on my end which makes me think this is a flake input being out of date.

For that you may find the solution is just updating your flake with `nix flake update nixpkgs`.
