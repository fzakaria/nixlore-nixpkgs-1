From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 11 Aug 2025 18:07:09 +0000
Message-ID: <419255.c3176231530@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3176231530
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same `denoDepsHash` as you.

I did a quick test and I'm not sure if this is required for a proper build without the type checking error, but after adding the following to `denoCompileFlags`:
```
    "--include=./build_plugs.ts"
    "--include=./build_bundle.ts"
    "--include=./build_web.ts"
    "--include=./silverbullet.ts"
```
It complains again about a dependency:
```
error: Import 'https://deno.land/x/esbuild@v0.25.1/mod.d.ts' failed.
```
Which indeed is not present:
```
-rw-r--r-- 1 nixbld nixbld 74643 Aug 11 17:58 mod.js
```
```
$ deno install --vendor --entrypoint ./silverbullet.ts ./build_web.ts ./build_bundle.ts ./build_plugs.ts
# . . .

$ rg mod.d
vendor/deno.land/x/esbuild@v0.25.1/mod.js
1:/// <reference types="./mod.d.ts" />
```
(The build requires `git` on `nativeBuildInputs`)
