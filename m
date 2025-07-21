From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Mon, 21 Jul 2025 21:49:06 +0000
Message-ID: <421686.c3099332596@nixpkgs.nixlore.dev>
In-Reply-To: <421686@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#issuecomment-3099332596
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But they are already evaled by Hydra, so I'm not quite sure what else this adds.

Are they? Specifically I am talking about updating `typst-packages-from-universe.toml` with CI. From my understanding the CI (nixpkgs-update) only supports automatic update script for a single package, not for a group of packages such as this case. Integrating the Typst packages update script into the `typst` package requires changing its version number. Otherwise the CI would ignore the update. This PR essentially is a workaround to this issue by creating an dedicated `typst-full` package, and its version number reflects something about the Typst packages (I agree that nobody cares the version number, but the CI does). Plus the `typst-full` is useful, so it makes sense to have this in nixpkgs.

If the update script is integrated by Hydra, so far I didn't not see any automatic commit to update the meta file of Typst packages
