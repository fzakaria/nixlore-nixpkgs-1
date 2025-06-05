From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.shiroa: shiroa CLI not being installed
Date: Thu, 05 Jun 2025 14:55:30 +0000
Message-ID: <414134.c2944885852@nixpkgs.nixlore.dev>
In-Reply-To: <414134@nixpkgs.nixlore.dev>
References: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134#issuecomment-2944885852
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`typstPackages` are packages from the Typst Universe registry. In the case of `shiroa`, it's CLI tool is not included in the registry, which need to be instantiated independently (which is your fix).

A few other comments:
`typst.withPackages` creates a typst binary linked with a set of declared packages. Instantiating `typst` and `typstPackages.*` separately requires you to manually link them together.
It would be convenient to include the CLI tool when instantiate `typst` with `typstPackages.shiroa`. However, IMO, it doesn't align with the goal of `typst.withPackages` and since `typst` doesn't allow shell command like `--escape-shell` in Tex, it makes no sense to include other command-line tool with it. Having the CLI tool as an independent package makes more sense to me
