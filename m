From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Fri, 09 May 2025 00:49:53 +0000
Message-ID: <380249.c2864790502@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2864790502
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/umami-software/umami/releases/tag/v2.18.0

Upgraded to Umami 2.18.0.
Also, changed the upgrade script so that it can handle updating the prisma-engines pin, meaning it should be fully unattended now!

Umami has changed from yarn to pnpm with this release, and so I had a lot of problems getting the `node_modules/.bin/prisma` script to work. I settled on a hack where I copied stuff manually from the node_modules dir, but I really don't like it.
Another solution would be to rely on `prisma` that is packaged in nixpkgs, but we'd need to pin it as well. I'm unsure if it is easy to override `pnpmDeps.hash`, so that could be a problem. Another problem with that route is that the derivation might change to the point that simply pinning the `src` and `pnpmDeps.hash` doesn't work anymore.
Either way, I'm open to suggestions.
