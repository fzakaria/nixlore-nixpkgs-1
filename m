From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Tue, 24 Oct 2023 17:05:11 +0000
Message-ID: <263108.c1777664009@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1777664009
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an upstream bug. From a quick look, this was probably introduced here: https://github.com/quarto-dev/quarto-cli/pull/6182
or more precisely in this file: https://github.com/quarto-dev/quarto-cli/pull/6182/commits/541287c75070d6e001f6bb5249ee71dc317b53f0#diff-477dc21184191b85ed1c39d9726c6943f3d3203e96484ed34d22511a3026c963

On x86_64-linux, the `toolsPath("pandoc")` call was replaced with `toolsPath("x86_64/pandoc")` in order to allow vendoring architecture-dependent tools.

But this moved the override variable from `QUARTO_PANDOC` to `QUARTO_x86_64/PANDOC`, which cannot exist.

Do you want to open an issue?
