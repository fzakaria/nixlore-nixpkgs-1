From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 110.95 -> 110.99.6.1
Date: Mon, 28 Oct 2024 18:55:05 +0000
Message-ID: <329975.c2442381157@nixpkgs.nixlore.dev>
In-Reply-To: <329975@nixpkgs.nixlore.dev>
References: <329975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329975#issuecomment-2442381157
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example of updating multiple hashes is here, in another package I maintain, if you're interested: https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/build-managers/buck2

In short, I'd recommend you just generate `.json` file somehow and then just use `builtins.fromJSON (builtins.readFile ./hashes.json)` in order to read the JSON into a nix attribute set. Handling everything from there is something I'm sure you can figure out.

Update scripts like this are a little fragile but it's often not too bad if you expect things won't change much e.g. as the maintainer of that package I know buck2 isn't going to change drastically, so it's worked reliably for months even though it just does `sed` and stuff.

In any case I'll merge this once I see the CI go green.
