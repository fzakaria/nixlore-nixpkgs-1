From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Thu, 20 Mar 2025 23:10:16 +0000
Message-ID: <391402.c2741858349@nixpkgs.nixlore.dev>
In-Reply-To: <391402@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#issuecomment-2741858349
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open question: What should the structure of the attribute set be?

## Previous

This is what it previously looked like:

```
lixPackages
  lix_2_90
    lix
    nix-eval-jobs
  lix_2_91
    ...
  latest
  stable
```

Pros:
- All versions clearly listed in one attribute set

Cons:
- Kinda clumsy to access different versions, it's weird that `lixPackages.lix_2_90` isn't actually Lix and you need `lixPackages.lix_2_90.lix` for that

## LLVM-style

We could have it be like LLVM or the Linux kernel:

```
lixPackages_2_90
  lix
  nix-eval-jobs
lixPackages_2_91
  ...
lixPackages_latest
```

Pros:
- All versions accessible at top-level
- `lixPackages_2_90.lix` is a pretty clear name

Cons:
- No single place to access all the versions. The kernel has `linuxKernel.packages`, but there's not really a good corresponding name for Lix. LLVM doesn't export any such attribute; there's `llvmPackagesSet` but it's not exported.

## Compromise-ish

This is the new structure I went with:

```
lixPackageSets
  "2.90"
    lix
    nix-eval-jobs
  "2.91"
  stable
  latest
lixPackages_2_90
  lix
  nix-eval-jobs
lixPackages_stable
...
```

Pros:
- All versions accessible at top level
- All versions accessible in one place under `lixPackageSets`
- `lixPackages_2_90.lix` is a good name

Cons:
- Versions under `lixPackageSets` have attr names that start with digits, so you need to quote them to access them: `lixPackageSets."2.90"`
- Attr names under `lixPackageSets` don't match attr names under `pkgs`, so the aliases need to be maintained manually: `lixPackages_2_90 = lixPackageSets."2.90"`
- This also makes the logic to set up the `lixVersions` alias a bit complex, although we'll only pay that cost for a few months

## Compromise-ish 2

Having top-level aliases is seen as clumsy and leading to bad code, particularly with LLVM and kernel package sets. Here's the new new structure:

```
lixPackageSets
  lix_2_90
    lix
    nix-eval-jobs
  lix_2_91
  stable
  latest
```


Pros:
- All versions accessible in one place under `lixPackageSets`
- No quoted attr names

Cons:
- `lixPackageSets.lix_2_90.lix` makes you type `lix` _three_ times, which sucks
