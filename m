From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sun, 29 Sep 2024 20:22:15 +0000
Message-ID: <345289.c2381590361@nixpkgs.nixlore.dev>
In-Reply-To: <345289@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#issuecomment-2381590361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if the server part is inherently broken on static builds, would it make sense to entirely skip the build? Haven't checkout how good this is doable though.

I think it would be more invasive to skip the build than I'd want to go at this stage. I just tried, but one thing leads to the next and it will result in quite a few `isStatic` conditions all over the file.

I'd rather move towards a separate `libpq` package eventually (see https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-2381375407). I'd still do the fix as proposed here, with the intention to eventually make the static postgresql backend actually work.
