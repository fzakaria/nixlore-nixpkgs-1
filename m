From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Sun, 03 Nov 2024 22:48:10 +0000
Message-ID: <352738.c2453606022@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2453606022
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For things like language servers, I wouldn't want a Neovim plugin resulting in those being pulled and added to the PATH.

Yet I think that's what many users expect, would hope for. See mason/nixvim etc. But if that can "reassure" you, this behavior would be off by default.

> Maybe such users should be telling the nvim wrapper to not provide specific dependencies?

makeWrapper accepts `--prefix`, `--set`, `--suffix` to PATH depending on what you want to use. I believe here `--suffix` would let neovim see the devShell program. It's also my preference but looking at home-manager's tracker, there are various opinions on the subject :'(
