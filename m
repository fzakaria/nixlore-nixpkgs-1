From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mecab-nodic,mecab,python3Package.uamqp,source-highlight: fix build with clang 16
Date: Sat, 04 Nov 2023 10:23:30 +0000
Message-ID: <265344.r1713740626@nixpkgs.nixlore.dev>
In-Reply-To: <265344@nixpkgs.nixlore.dev>
References: <265344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265344#pullrequestreview-1713740626
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest putting this in `pkgs/tools/text/mecab/base.nix` (after `configureFlags`), since both of these derivations (`default.nix` and `nodic.nix`) derive their attribute sets from the one in `base.nix`. It's the same derivation, but one is with the `ipadic` dictionary (`default.nix`), and the other one is without it (`nodic.nix`).
