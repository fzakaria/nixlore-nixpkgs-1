From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sat, 30 Nov 2024 16:02:44 +0000
Message-ID: <345289.c2509017386@nixpkgs.nixlore.dev>
In-Reply-To: <345289@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#issuecomment-2509017386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, it still fails with

Right, so while I opened this PR against staging, I was still testing on master, where v16 was the default. This only breaks for v17, where we added new tools for building the docs:

https://github.com/NixOS/nixpkgs/blob/60a1ffe606ada6e593e311da77c33be5192de4ea/pkgs/servers/sql/postgresql/generic.nix#L113

Seems like we should have technically added a `nativeBuildInput` of `libxml2`, too. But since this was in `buildInputs` already, and we don't build with `strictDeps = true` - this was not a problem as long as not building cross. Also confirmed that postgresql_17 is failing with strictDeps for the same reason on master.

Thus: I enabled strictDeps and added libxml2 as a nativeBuildInput. This should fix it and prevent regressions.
