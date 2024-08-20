From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: 1.80.0 -> 1.80.1, add zlib dependency on Darwin
Date: Tue, 20 Aug 2024 18:48:01 +0000
Message-ID: <333387.c2299526857@nixpkgs.nixlore.dev>
In-Reply-To: <333387@nixpkgs.nixlore.dev>
References: <333387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333387#issuecomment-2299526857
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They usually do, but in this case, the only difference between 1.80.0 and 1.80.1 is two bug fixes in rustc, so I suppose they didn't bother with a new Cargo version that would have been identical to the previous one.

```ShellSession
% nix-shell -I nixpkgs=channel:nixos-unstable -p rustc
these 3 paths will be fetched (223.10 MiB download, 1180.35 MiB unpacked):
  /nix/store/j0n6nfs2jznrxl7r8yq8nvc683v16vxr-llvm-18.1.8-lib
  /nix/store/pzbhqvfp6lxjpb816f3p4gp2nipavv75-rustc-1.80.1
  /nix/store/ch5mgr7p0i47d8f7xbga2r1qdzhxqcnb-rustc-wrapper-1.80.1
copying path '/nix/store/j0n6nfs2jznrxl7r8yq8nvc683v16vxr-llvm-18.1.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/pzbhqvfp6lxjpb816f3p4gp2nipavv75-rustc-1.80.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ch5mgr7p0i47d8f7xbga2r1qdzhxqcnb-rustc-wrapper-1.80.1' from 'https://cache.nixos.org'...
% rustc --version                                      
rustc 1.80.1 (3f5fd8dd4 2024-08-06) (built from a source tarball)
```
