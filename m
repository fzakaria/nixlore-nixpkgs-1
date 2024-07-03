From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 01:58:55 +0000
Message-ID: <322573.c2204890850@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2204890850
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a little more on this and this variant seems to somehow work (in the sense that it is possible to print version, login and list dbs) but it feels very brittle and I really don't have much understanding of any model assumed by `pnpm` (ie what should go where) so I guess it can be done better. In particular, this copies an entire `node_modules` dir which is used in the build process across a monorepo which prob is adding too much to the resulting package.

getting closer, now i'm looking at this when i run the derivation as part of a larger nixos deploy

```
 > error: collision between `/nix/store/8h5s7xk9pq5i0nqv5qhs6pn4vw8mrj5f-typescript-5.5.2/lib/node_modules/typescript/package.json' and `/nix/store/pxji292jk5b1mqz45vyfhhgi9x8j723r-wrangler-3.62.0/lib/node_modules/typescript/package.json'
```

i'm guessing i pull in typescript as part of the build or something, but i'm not sure if that's a good solution. there are probably other npm deps after typescript. i'm definitely way out past my ski's here, but i'll try hacking a bit at this on my laptop for a while.
