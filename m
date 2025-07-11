From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Fri, 11 Jul 2025 08:50:47 +0000
Message-ID: <419255.c3061311378@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3061311378
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki

> Thats what i ment with the original comment. How do you think of solving this? My proposal was to try using deno itself, to avoid complexity, unsure if deno has some interfaces to support it.

As I said in my comment before:

> Last week I finally managed to do exactly that for the jsr and http packages using deno's provided [library](https://jsr.io/@deno/cache-dir/doc/~/HttpCache.prototype.set). It took a while to find it and how to use it, though.

This interface only works for https and jsr imports, though. Yesterday @rorosen helped me to write a small rust wrapper around that interface, which you can look at here: https://github.com/NixOS/nixpkgs/pull/419255/files#diff-657a96d5ebec4ff9ca7cf304c40ec07d4eb6f05b12b910577aa4719377f14e10

I had a wrapper written in deno before, but it proved difficult packaging that wrapper cleanly with nix, without this very PR (chicken and egg problem).

 Currently, I handle npm imports manually. Which means there is also only limited support.
 
 I outlined all the features that I am aware of, both missing and implemented, in the readme, I wrote for the fetcher
 
https://github.com/aMOPel/nixpkgs/blob/feat/buildDenoPackage-second/pkgs/build-support/deno/fetch-deno-deps/readme.md
