From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Wed, 25 Sep 2024 16:55:24 +0000
Message-ID: <344039.c2374632522@nixpkgs.nixlore.dev>
In-Reply-To: <344039@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#issuecomment-2374632522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way to solve both of this would me to create a wrapper around `mkDerivation` specifically for postgresql extensions - and then prepend the `postInstall` hook code to the derivation-provided `postInstall` code. This would always run first, making `postInstall` work normally again. This wrapper would have to be used explicitly - and all postgresql extensions would do so. Other packages would not be affected.

Did that. This works very nicely now. I built all extensions on aarch64-darwin and x86_64-linux - all of them have the same build result as on master, so succeed when they did before, and fail with the same errors when they did before. But overall, we have **much** less code in `ext/` - extensions just mostly "work out of the box" now.

The first three commits had already been merged to master earlier, just putting them here to make my rebasing easier later. The last commit is the one to look at.
