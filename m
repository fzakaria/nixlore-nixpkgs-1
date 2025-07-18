From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Fri, 18 Jul 2025 13:45:58 +0000
Message-ID: <397184.c3089535542@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-3089535542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2873688261 would work around the issue, the actual proper solution would be to never use `assert` or `throw` for "available on this platform or not" decisions. When a package is not available on a platform, it should ideally *not be available as an attr at all*. This would solve all CI problems.

Example:
```
nix-build -A linuxPackages_zen.zfs_unstable --argstr system aarch64-darwin
error: assertion '(stdenv).hostPlatform.isLinux' failed
```

The whole `linuxPackages` should just not be a thing on darwin. Alternatively, for better UX, these attributes could be conditional on whether aliases are allowed or not:
- If aliases are enabled & the system is supported: return package.
- If aliases are not enabled & the system is supported: return package.
- If aliases are enabled & the system is not supported: throw error.
- If aliases are not enabled & the system is not supported: attr should not even exist.

With the last part, we would not need to catch these via `tryEval` - and would get actual eval errors reported properly.

This is probably a big refactor across the tree to get there...
