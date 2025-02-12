From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Wed, 12 Feb 2025 22:32:06 +0000
Message-ID: <380249.c2654986063@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2654986063
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the prisma engine env vars, I tested and it seems only PRISMA_QUERY_ENGINE_LIBRARY is needed, so that's why I only set that (in the package). The other variables seem to not be used in production at least;

That's correct. You also need `PRISMA_SCHEMA_ENGINE_BINARY` to run `prisma migrate deploy` but only `PRISMA_QUERY_ENGINE_LIBRARY` is used in the Prisma Client itself at run time.

`PRISMA_QUERY_ENGINE_BINARY` exists but you don't need it, and the other two don't even exist and will not be checked by Prisma.
