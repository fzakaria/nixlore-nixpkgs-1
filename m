From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.elaborate: set hasSharedLibraries=true for ghcjs platform
Date: Mon, 13 May 2024 15:41:49 +0000
Message-ID: <309879.c2108055991@nixpkgs.nixlore.dev>
In-Reply-To: <309879@nixpkgs.nixlore.dev>
References: <309879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309879#issuecomment-2108055991
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That particular evaluation error is fixed after #309089. I haven't touched this flag because I'm not sure what should necessarily go there. The platform meta data is usually used to determine what the  produced libraries will have for an extension. In `pkgsCross.ghcjs` we can't build normal C libraries and GHC will only ever produce archive files, so it would seem wrong to say we have shared libs.
