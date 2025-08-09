From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sat, 09 Aug 2025 06:18:35 +0000
Message-ID: <419255.c3170405333@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3170405333
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for your work @aMOPel 
I was trying to build [silverbullet](https://github.com/silverbulletmd/silverbullet/) on this commit https://github.com/silverbulletmd/silverbullet/commit/d77f0286d8eb43c241aba8597d29d7e09d51d7b3 using `buildDenoPackage` from this PR, but it seems that its not fetching all the dependencies:

```
 > error: Import 'https://deno.land/x/fuse@v6.4.1/dist/fuse.d.ts' failed
```

Running a `deno install` locally produces the following:

```sh
$ deno install --vendor --entrypoint ./silverbullet.ts
# . . .
$ ls -lrt vendor/deno.land/x/fuse@v6.4.1/dist/
total 24
-rw-r--r-- 1 aorith aorith 15426 ago  9 07:59 fuse.esm.min.js
-rw-r--r-- 1 aorith aorith  6894 ago  9 07:59 fuse.d.ts
```

Whereas if I add the same debug `ls` on `deno-build-hook.sh` the content is:

```
       > total 16
       > -rw-r--r-- 1 nixbld nixbld 15426 Aug  9 06:04 fuse.esm.min.js
```
