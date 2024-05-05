From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Sun, 05 May 2024 18:08:42 +0000
Message-ID: <307840.c2094899146@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2094899146
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized..is there a reason you're using the yarn tooling? The project uses pnpm, which there is currently no tooling for. In that case, you should probably try to use the normal npm tooling.

Well, yarn and pnpm are quick drop-in replacements for npm. All I need is bit-exact reproducible dependency fetching for the dependencies needed by the project. I opted for yarn, as the produced yarn.lock is precise enough to always fetch the exact same dependency and therefor already implemented in nixpkgs with yarn2nix
Idk if package-lock produced by (p)npm suffices for that use case, and even if it does it's harder, as I haven't find a solution that provides me all the fetched dependencies in a derivation like yarn2nix does.

But if anyone can tell me how to build a FOD (fixed output derivation) that has all the dependencies needed by the project **including the local, relative path one** I am happy, no matter if it uses pnpm, yarn or whatever. Sure it would even be better if it's pnpm as the project maintainer of rquickshare is already using that, but that's not necessary I'd say.
