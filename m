From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-treesitter.tests.check-queries
Date: Fri, 13 Sep 2024 17:58:28 +0000
Message-ID: <333372.c2349689232@nixpkgs.nixlore.dev>
In-Reply-To: <333372@nixpkgs.nixlore.dev>
References: <333372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333372#issuecomment-2349689232
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collisions in treesitter grammars are impossible, as treesitter chooses the first grammar it finds, and ignores others (to allow plugins overwrite built-in grammars).

Though bisected this to 51e69413cfc928d02e19c27c9342af2931166d4d, maybe that's also an upstream bug?
