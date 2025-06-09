From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Mon, 09 Jun 2025 16:47:36 +0000
Message-ID: <402103.c2956340919@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-2956340919
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the added updateScripts, r-ryantm will be be able to update the packages. e.g. https://nixpkgs-update-logs.nix-community.org/libpthread-stubs
However if new dependencies or pkg-config modules are added, the derivations have to be edited manually like for almost every other package. I would argue this won't be happening any more tho because Xorg is maintenance only.
The big thing the migration is doing, is untangling the messy `pkgs/servers/x11/xorg/overrides.nix` and adding meta info such as `description`, `homepage` and `license`.
