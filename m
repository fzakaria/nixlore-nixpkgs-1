From: "alaestor" <alaestor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: protonhax
Date: Thu, 23 Jul 2026 22:01:53 +0000
Message-ID: <334957.c5063971620@nixpkgs.nixlore.dev>
In-Reply-To: <334957@nixpkgs.nixlore.dev>
References: <334957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334957#issuecomment-5063971620
X-GitHub-Login: alaestor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I struggled getting the upstream protonhax to work as intended in NixOS due to a chain of issues, mainly revolving around it not being able to reliably launch processes into the same environment as steam / pressure-vessel / the game... From subtle script bugs like unquoted paths, to NixOS issues when launching processes ranging from dynamic linking, and python dependencies expected by steam; I was about five or six "fixes" deep when I just gave up.

So [I've forked and overhauled it](https://codeberg.org/alaestor/protonhax-nix/) (using LLMs). Drop-in replacement. The `init` path behaves as a long-lived broker rather than merely an environment-data-collection mechanism; `run` now instructs the broker via IPC to spawn processes inside the same environment. I also took the liberty of refining the UX a little so the appid parameter is optional if `protonhax ls` only lists one id (which is usually the case...), and I added a `--log` flag to allow debugging without having to edit the script as upstream describes in their readme.

Normally I'd remark something about "it works on my machine," but this is nix, so odds are good.  Not really intended for public consumption, use at your own risk, blablabla; but I thought it may be useful to someone.
