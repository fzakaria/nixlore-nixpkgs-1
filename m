From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Limit check-by-name checks to specific paths
Date: Tue, 09 Apr 2024 12:52:53 +0000
Message-ID: <302218.c2045114137@nixpkgs.nixlore.dev>
In-Reply-To: <302218@nixpkgs.nixlore.dev>
References: <302218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302218#issuecomment-2045114137
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really possible in general to know the exact files needed statically. E.g. https://github.com/NixOS/nixpkgs/blob/bea21e5fa998eab952d8c1419b0ea89d7e6d6f24/pkgs/top-level/stage.nix#L309-L320 determines the top-level attributes, of which `all-packages.nix` is just one source, but there are others like `aliases.nix`, etc. And considering that the check is fairly quick, I don't think it's a problem to always run it.
