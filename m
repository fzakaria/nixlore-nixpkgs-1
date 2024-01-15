From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: fix build with `strictDeps = true;`
Date: Mon, 15 Jan 2024 13:20:03 +0000
Message-ID: <281042.c1892165335@nixpkgs.nixlore.dev>
In-Reply-To: <281042@nixpkgs.nixlore.dev>
References: <281042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281042#issuecomment-1892165335
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand this fix: `pkg-config` isn't a compiler, so, according to the Nixpkgs manual, whether it's in `nativeBuildInputs == depsBuildHost` or `depsBuildBuild` shouldn't matter.  I checked the PATH with and without `strictDeps` and it's correctly added in either case.

The problem seems to be that with `strictDeps` the setup hook that collects the .pc files into PKG_CONFIG_PATH is not executed. I guess this is on purpose, but why?

Also, if this package is incorrect, then there are probably several thousands more: I've never seen `pkg-config` added to `depsBuildBuild`, but always to `nativeBuildInputs`.
