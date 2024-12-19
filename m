From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 22:17:46 +0000
Message-ID: <347818.c2555869739@nixpkgs.nixlore.dev>
In-Reply-To: <347818@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#issuecomment-2555869739
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module seems to work, but I've found a couple of issues with the manual.
> I've also had to use nix-shell to get `bonsaictl` binary for testing, is this fine to not have it in `environment.systemPackages`?

seems reasonable to have `bonsaictl` on the environment: went ahead and added that. also applied the manual changes you suggested. CI [failed](https://github.com/NixOS/nixpkgs/actions/runs/12421366603/job/34680897129) to build the manual, but the error message doesn't make sense to me and the manual builds fine locally using the same command: `nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux`.
