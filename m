From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wikiman: build actual sources
Date: Thu, 05 Jun 2025 16:14:25 +0000
Message-ID: <414184.c2945135168@nixpkgs.nixlore.dev>
In-Reply-To: <414184@nixpkgs.nixlore.dev>
References: <414184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414184#issuecomment-2945135168
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think of another way:
- Package each wiki seperately
- Create a nixos module that wraps wikiman in an FHS environment
- Allow the user to set something like `programs.wikiman.wikiPackages = with pkgs.wikiman.wikis; [ arch gentoo ];`

Because a bug chunk of the source of wikiman seems to revolve around FHS directories. I reckon that would be hard to patch out / upstream / maintain in-tree here.

Or is that what you meant with your second point?

Also, I think you got the source URL wrong: according to the nix file it's https://github.com/filiparag/wikiman

cc @pluiedev as they are the maintainer
