From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 23:08:01 +0000
Message-ID: <298737.r1956671953@nixpkgs.nixlore.dev>
In-Reply-To: <298737@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#pullrequestreview-1956671953
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan awesome job getting this push up! Its exciting to have the SCION modules and this freestanding test.

Had a couple of comments but overall I think this looks solid. I mentioned this for the control daemon but for all the daemons included here: Would it be possible to include a `environment.etc."scion/<daemon>.conf".source = confFile;`? Its really nice to have the unit files reference things in `/etc` instead of `/nix/store` :slightly_smiling_face:

Running `nix build .#nixosTests.scion-freestanding-deployment` passes with flying colors :rocket:
