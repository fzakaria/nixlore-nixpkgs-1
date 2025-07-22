From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: fix build on darwin
Date: Tue, 22 Jul 2025 14:56:39 +0000
Message-ID: <418144.rc2222824167@nixpkgs.nixlore.dev>
In-Reply-To: <418144.patch.257439de746a@nixpkgs.nixlore.dev>
References: <418144@nixpkgs.nixlore.dev> <418144.patch.257439de746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418144#discussion_r2222824167
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
> @@ -32,6 +33,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      "test_no_perms"
>    ];
> +  checkFlags =
> +    [
> +      # had concurrency issues on 64 cores, also tests is quiet fast compared to build
> +      "--test-threads=1"
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

Using `dontUseCargoParallelTests = true` might be cleaner:

```suggestion

  # had concurrency issues on 64 cores, also tests are quiet fast compared to build
  dontUseCargoParallelTests = true;
  checkFlags = lib.optionals stdenv.isDarwin [
```
