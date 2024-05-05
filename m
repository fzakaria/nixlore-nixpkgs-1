From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Sun, 05 May 2024 19:47:46 +0000
Message-ID: <307840.c2094927028@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2094927028
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, Im unsure how to deal with local deps; probably requires some sort of patching to the package.json. However, I will say that instead of using local deps, the "correct" thing to do would probably for upstream to use workspaces. However, because we don't have pnpm tooling, that wouldn't quite work for us atm since pnpm uses its own separate workspaces files rather than a field in the package.json, so we wouldn't be able to use the workspaces support that yarn2nix has.

With that knowledge here's what i would do, at least conceptually:
1. Make a derivation for the core_libs package separately. 
2.  Use the pkgConfig property in mkYarnPackage to override the dependency to that derivation.
