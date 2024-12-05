From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.1 -> 1.11.2, julia_19{,-bin}: drop
Date: Thu, 05 Dec 2024 01:26:48 +0000
Message-ID: <361178.r2480217169@nixpkgs.nixlore.dev>
In-Reply-To: <361178@nixpkgs.nixlore.dev>
References: <361178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361178#pullrequestreview-2480217169
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia_111` looks good, with 8 package failures out of 1000.

`julia_111-bin` is failing on all package builds. Actually, it's also failing on `master` with the same issue. The main error seems to be this:

```
> nix run --impure --expr 'with import ./. {}; julia_111-bin.withPackages ["Plots"]' -L
...
LoadError: GitError(Code:ERROR, Class:SSL, failed to load CA certificates: 0xffffc200 - PK - Read/write of file failed)
...
ERROR: Failed to precompile Pkg [44cfe95a-1eb2-52ea-b672-e2afdf69b78f] to "/build/home/.julia/compiled/v1.11/Pkg/jl_z0P6VE".
```

It probably doesn't need to block this PR, but `Pkg`-related stuff in `julia_111-bin` seems to have big problems at the moment (cf also https://github.com/NixOS/nixpkgs/issues/350590).
