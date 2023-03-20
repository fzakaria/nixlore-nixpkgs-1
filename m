From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Mon, 20 Mar 2023 19:39:47 +0000
Message-ID: <295033.c1988793125@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793125
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is a good idea in general, here's some good parts about it:
- It establishes a clear separation between content that needs to be updated by humans vs. content that can be updated by a machine
- It removes the need for a lot of hacky heuristics in https://github.com/Mic92/nix-update and https://github.com/ryantm/nixpkgs-update
- Tooling shouldn't need to modify/generate Nix at all. The value model of Nix is just JSON with functions, but you can't reasonably generate useful functions, so you might as well not use Nix and generate JSON instead. All processing of that JSON can be done in a separate, human-written Nix file.
- This moves more towards standardization, maybe allowing third-parties to also use the same approach and tooling, and in general having more stable guarantees

Also, this is pretty much just lockfiles, which is already heavily and successfully used by a lot of tools. Flakes in fact as well, which leads me to think that Flakes and Nixpkgs could use the same standard of locking sources.
