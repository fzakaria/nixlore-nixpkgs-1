From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 17:55:44 +0000
Message-ID: <397129.c2790518579@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790518579
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the reason the manpages aren't created: (from `openjdk24` logs)
> checking for pandoc... no, cannot generate full docs

Then some 400-odd lines later:
> Warning: pandoc not found. Not generating man pages

Makes sense. Adding `pandoc` to `nativeBuildInputs` for `openjdk/generic.nix` I suppose.
