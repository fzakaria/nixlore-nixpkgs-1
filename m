From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpn.fetchDeps: fetchDeps not rebuilding when packages updated for workspace package
Date: Wed, 09 Apr 2025 19:56:22 +0000
Message-ID: <397412.c2790848555@nixpkgs.nixlore.dev>
In-Reply-To: <397412@nixpkgs.nixlore.dev>
References: <397412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397412#issuecomment-2790848555
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Unfortunately the pnpm-lock.yaml file is not in pnpmDeps

> Ah I did not know this, and it's a bit unexpected to me. I'd assume the lockfile to be a dependency of the deps derivation and for the latter to rebuild if the former changes. Is it not included in full since it might only be a subset of its values that actually are relevant for a given deps derivation?

If you build `pnpmDeps` and look into its files, you'll see something like this:
```console
/nix/store/d7c4i9wzw1q5x3sln6ssxa9lp0c2vf44-pnpm-fetch-deps-issue-repro-pnpm-deps/
└── v10
    ├── files
    │   ├── 00
    │   ├── 01
# similar results omitted
    │   ├── fe
    │   └── ff
    └── index
        ├── 00
        ├── 01
# similar results omitted
        ├── fe
        └── ff

516 directories, 0 files
```
It contains everything that is needed for `pnpm install`, it doesn't have a lockfile.

Similarly, building `npmDeps` on an npm project, it contains a lockfile, most likely only for displaying that error message:
```console
/nix/store/5hz2gj4h14iyshdzcry25lnidnccpk1k-pnpm-fetch-deps-issue-repro-1.0.0-npm-deps
├── _cacache
│   ├── content-v2
│   │   └── sha512
│   │       └── d3
│   │           └── f0
│   │               └── 3dac3cbd3fb709fbcc3573d583f55ffff568f5e427b630fcfc462eb4df6baccfe35f78fc71e4070dddb37eafa64bea3128d3aebfc8d601ded9f8a50131f8
│   └── index-v5
│       └── 4d
│           └── 38
│               └── 3bc594d72969f971d43c17f81a4060611c3bf18d372308fd99d6e8bf5740
└── package-lock.json

9 directories, 3 files
```

We could easily add a `pnpm-lock.yaml` file to `pnpmDeps`, but that would require everyone to regenerate `pnpmDeps.hash`, because there's a new file affecting the hash. In a single PR we can change it all across nixpkgs, but that still breaks other people's workflow who are relying on `pnpm.fetchDeps` in their own projects, or other people's PRs. It's not worth the trouble now, but when we do need to update the hashes (like when pnpm changed the store version between major versions 9 and 10), we can also add the lockfile.
