From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: fix build of SOP libraries
Date: Fri, 03 May 2024 23:45:08 +0000
Message-ID: <308919.rc1589810935@nixpkgs.nixlore.dev>
In-Reply-To: <308919.patch.90e0533ffa68@nixpkgs.nixlore.dev>
References: <308919@nixpkgs.nixlore.dev> <308919.patch.90e0533ffa68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308919#discussion_r1589810935
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2624,11 +2624,11 @@ self: super: {
> [...]
> +  # Raise version bounds for base
> +  lens-sop = doJailbreak super.lens-sop;
> +
>    # Raise version bounds for hspec
> -  records-sop = appendPatch (fetchpatch {
> -    url = "https://github.com/kosmikus/records-sop/pull/11/commits/d88831388ab3041190130fec3cdd679a4217b3c7.patch";
> -    sha256 = "sha256-O+v/OxvqnlWX3HaDvDIBZnJ+Og3xs/SJqI3gaouU3ZI=";
> -  }) super.records-sop;

```
Running phase: patchPhase
applying patch /nix/store/h873fgkxxgxrmdmn4czxh7lzv8l6wxfd-d88831388ab3041190130fec3cdd679a4217b3c7.patch
patching file records-sop.cabal
Hunk #1 FAILED at 50.
1 out of 1 hunk FAILED -- saving rejects to file records-sop.cabal.rej
error: builder for '/nix/store/084g16rjasb2ja2rq9yxx2iqpz12ahal-records-sop-0.1.1.1.drv' failed with exit code 1;
```
