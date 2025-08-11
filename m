From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 11 Aug 2025 10:44:17 +0000
Message-ID: <419255.c3174191088@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3174191088
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is imported in a `@deno-types` declaration (now called `@ts-types`)
```
web/fuse_search.ts
1:// @deno-types="https://deno.land/x/fuse@v6.4.1/dist/fuse.d.ts"
```

This is very frustrating to add as a feature, because these types are only in the source files, not in the lock, but the fetcher already needs to know about them.

I could either pass the source files along with the lock file to the fetcher, but this creates problems with the updating of the hash.

Right now there is a check that tells you that the lock file has changed and you need to update the hash of the denoDeps, which will then result in a refetch.

Doing the same thing for the whole source code would mean refetching on every code change while developing.

Instead what I need is another derivation, before the fetching step, that takes the src code as input and returns a json with all the `@ts-types` urls in the source code (just by using grep). this json is passed to the fetcher and the urls in there are also fetched. the json can then be checked every time when building and if it changes, you need to update the deps hash.

As far as I understand this would not create an IFD so this should be fine.
