From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Mon, 16 Sep 2024 20:12:41 +0000
Message-ID: <341237.c2353847123@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2353847123
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the problems here run deeper than just that env var. I'm honestly a bit confused. 

About Chicken looking at `XDG_DATA_DIRS` as an addition to `CHICKEN_REPOSITORY_PATH`, I will bring that up. It might make it into Chicken 6; I doubt there'll be all that many additions to Chicken 5 in the future. EDIT: it looks like XDG_DATA_DIR is not a location for libraries. Maybe I misunderstood the suggestion?

> Should we make these defaults and attempt to make chicken-install work out of the box? The default paths will never be writeable in nix.

That is a tricky one. I suppose these could be set to e.g. `${XDG_DATA_HOME}/chicken/${toString chicken.binaryVersion}`. But the issue on top of that one is that eggs that install binaries install them by default to `${CHICKEN_INSTALL_PREFIX}/bin`.

This should be changed upstream; I do not know what the canonical directory for this is, though. I assumed it is `$HOME/.local/bin`, and indeed this seems to be the recommendation of the XDG spec. This would require a new upstream env variable, maybe `CHICKEN_INSTALL_BINARY_REPOSITORY`.
