From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.26 -> 2.11.30
Date: Wed, 05 Feb 2025 14:03:18 +0000
Message-ID: <379601.c2636940089@nixpkgs.nixlore.dev>
In-Reply-To: <379601@nixpkgs.nixlore.dev>
References: <379601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379601#issuecomment-2636940089
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, what @Defelo said is that you can just set `lib.fakeHash` temporarily to make Nix give you the correct one, and you just swap it out.

But what I usually do is just run `APP=stats; nix-shell --pure ./maintainers/scripts/update.nix --argstr package "$APP"`. This will update the version and hash for you, and you can just rebase the commit to include the diff and changelog links
