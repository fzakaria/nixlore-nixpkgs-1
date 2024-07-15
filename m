From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: update and fix lscpu warning
Date: Mon, 15 Jul 2024 22:08:27 +0000
Message-ID: <322374.rc1678448548@nixpkgs.nixlore.dev>
In-Reply-To: <322374.rc1676833410@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev> <322374.rc1676833410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374#discussion_r1678448548
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/ignore_phys_cores_in_build_env.patch b/pkgs/development/python-modules/joblib/ignore_phys_cores_in_build_env.patch

I don't think a stub would be a good choice, since this behavior only need to happen when this package is used during other package build. And having a stub would only complicate things.

Regarding the nix-shell problem, I found a different solution, using `NIX_BUILD_TOP == "/build"`. Nix-shell would have it set to `/tmp`. And unless you are in chroot environment, you probably won't have `build` directory in the root.
