From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:36:04 +0000
Message-ID: <324693.c2241781530@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2241781530
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please wait at least 2 weeks before pushing 4.19 in stable release in case major problems are found after release that need management.
> 
> For context i am trying to manage the xen deployment in NiXium's mission critical environment to quickly switch via disko to non-xen setup in case there are issues and this would be a welcomed management, ideally longer period between updates so that stable lags behind.

Use `pkgs.xenPackages.xen_4_18` instead of `pkgs.xen`. I will continue to maintain 4.18 until it reaches EOL. Once your systems are ready, upgrade by changing your package to `pkgs.xenPackages.xen_4_19`. When in doubt, check the `meta.branch` attribute; only the main `pkgs.xen` will change branches without warning.

Out of respect to other users who need a bleeding-edge Xen, I will not be postponing major updates to the main package, as these pinned versions are available.
