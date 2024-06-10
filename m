From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 11:31:15 +0000
Message-ID: <318015.rc1633093869@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438660@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1633093869
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh

> The existing mkWarnPackage function. Or is that sufficiently different that that doesn't make sense?

My observation after delving a bit to the inner details of `mkYarnPackage` (which are very messy in my experience), is that nothing there relies upon any Nix function defined in `pkgs/build-support/node/fetch-yarn-deps`. The only relation between `mkYarnPackage` and `fetchYarnDeps` is the `offlineCache` attribute that is required by both `mkYarnPackage` and `yarnConfigHook`.
