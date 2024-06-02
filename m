From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 02 Jun 2024 20:05:42 +0000
Message-ID: <294504.c2144005272@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2144005272
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, meanwhile I was able to confirm that:
- This branch as-is, does not build successfully - LTO on darwin is still broken.
- Rebased on #307880 (`wolfgangwalther/nixpkgs/ld64-postgresql-outputs`) does work fine for `postgresql`. I also tested all versions from 12 to 16.
- I was not able to confirm for `postgresql_jit`, yet. This rebuilds the world and takes forever. `llvm` as @dbaynard mentioned above. I suspect it will work, though.

I had to add another patch in 87a9ade652be367c58fecacd366be396202104c7. However that patch applies cleanly on all versions from 12 to 17 and, while changing a few lines, is not really invasive. It just allows LTO on darwin to strip the unused paths to avoid cyclic dependencies.

We will have to wait for #307880 before we can continue here.
