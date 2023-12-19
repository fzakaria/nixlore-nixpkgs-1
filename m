From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 19 Dec 2023 15:55:27 +0000
Message-ID: <275195.c1863029233@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1863029233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I released this PR a bit too soon.
I realized that some tests require packages that depend on broken dependencies.
Right now, I am struggling to fix `python311Packages.plotnine`...
- ...which is required by `python311Packages.bsuite`...
- ...which is required by `python311Packages.rlax`...
- ...which is required by `python311Packages.dm-haiku`...
- ...which is required by `python311Packages.open-spiel`...
- ...which is required by `python311Packages.shimmy`...
- ...which is required by the tests of `python311Packages.torchrl`.

Some `plotnine` tests fail for no reason. I can't replicate them in a non-nix environment (using a python `venv`).
Progress tracked in https://github.com/NixOS/nixpkgs/pull/275438.
