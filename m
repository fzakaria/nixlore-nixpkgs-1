From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs CI is failling with "429 (Too Many Requests)."
Date: Sat, 19 Apr 2025 12:53:35 +0000
Message-ID: <329980.c2816696186@nixpkgs.nixlore.dev>
In-Reply-To: <329980@nixpkgs.nixlore.dev>
References: <329980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329980#issuecomment-2816696186
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Happened again here](https://github.com/NixOS/nixpkgs/actions/runs/14522091553/job/40745286719?pr=399529)

This was the "Eval / outpaths" job and it had this to say:

```
Run nix-build nixpkgs/ci -A eval.singleSystem \
unpacking 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz' into the Git cache...
warning: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz': HTTP error 429

       response body:

       429: Too Many Requests; retrying in 312 ms
warning: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz': HTTP error 429

       response body:

       429: Too Many Requests; retrying in 662 ms
warning: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz': HTTP error 429

       response body:

       429: Too Many Requests; retrying in 1049 ms
warning: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz': HTTP error 429

       response body:

       429: Too Many Requests; retrying in 2102 ms
error:
       … while calling the 'import' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/ci/default.nix:19:10:
           18|
           19|   pkgs = import nixpkgs' {
             |          ^
           20|     inherit system;

       … while realising the context of a path

       … while calling the 'fetchTarball' builtin
         at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/ci/default.nix:12:7:
           11|     if nixpkgs == null then
           12|       fetchTarball {
             |       ^
           13|         url = "[https://github.com/NixOS/nixpkgs/archive/${pinnedNixpkgs.rev}.tar.gz](https://github.com/NixOS/nixpkgs/archive/$%7BpinnedNixpkgs.rev%7D.tar.gz)";

       … while fetching the input 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz'

       error: Failed to open archive (Source threw exception: error: unable to download 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz': HTTP error 429

              response body:

              429: Too Many Requests)
```
