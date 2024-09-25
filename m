From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{sf, terra, vapour}: fix builds on darwin
Date: Wed, 25 Sep 2024 23:25:04 +0000
Message-ID: <344498.c2375440726@nixpkgs.nixlore.dev>
In-Reply-To: <344498@nixpkgs.nixlore.dev>
References: <344498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344498#issuecomment-2375440726
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're fixing the issue in the wrong place, the problem is `PROJ`'s pkg-config configuration file. Pkg-config on linux is patched to ignore `Requires.private` (except for static building) as all those libraries are in the rpath, not sure why this isn't ignored here on darwin though. No idea who to ping here, pkg-config has no listed maintainers.
