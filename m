From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 04 Aug 2025 14:16:10 +0000
Message-ID: <419255.c3150909658@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3150909658
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki
@philiptaron
@winterqt
@GetPsyched
@fricklerhandwerk
@ofalvai
@06kellyjac
@emilazy 

**This is a reopen of the reverted PR https://github.com/NixOS/nixpkgs/pull/407434**

This PR is ready for review. 

You don't need to read the PR comments above, as that was mainly about me understanding nixpkgs' requirements and emilazy explaining them to me

You can build the tests locally with 
```sh
nix build -f . --option allow-import-from-derivation false tests.build-deno-package
```
but mind that it will take a long time, since this PR adapts the `pkgs.deno` package, which means you have to fully rebuild it.

Compared to the previous PR, mainly the custom fetcher changed.

To understand what is going on in the fetcher, you can read this documentation I wrote about the features, the fetcher needs to have:

https://github.com/NixOS/nixpkgs/blob/bd54b5e47f0a7858336b38fa30aaea7541841eb5/pkgs/build-support/deno/fetch-deno-deps/readme.md

And to understand the general architecture of the fetcher, you can read this documentation, which is also a collection of general problems that language build helpers need to solve, along with a proposal for a standardized architecture, which could be improved upon and added to the nixpkgs documentation:

https://github.com/NixOS/nixpkgs/blob/bd54b5e47f0a7858336b38fa30aaea7541841eb5/pkgs/build-support/deno/fetch-deno-deps/generic-fetcher-architecture-docs.md
