From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-tools.rust-synapse-compress-state: 0.1.3 -> 0.1.4
Date: Fri, 26 Apr 2024 10:50:53 +0000
Message-ID: <303704.c2079151169@nixpkgs.nixlore.dev>
In-Reply-To: <303704@nixpkgs.nixlore.dev>
References: <303704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303704#issuecomment-2079151169
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What’s the issue with the lock file? I have no clue of rust packaging best practices. That’s a lot of data to check-in. Is this the recommended way now? Is there a reason that the cargoHash solution does not work anymore?
> > Edit: I have been notified that the lock file is needed because a dependency is a git reference with missing hash.
> 
> I pinned the git reference dependency upstream, so the next version of the package won't need the Cargo lock hopefully.

Thanks, though this sadly won't allow us to remove the `Cargo.lock` as there still is no integrity hash in `Cargo.lock` for the git dependency; only removing all git dependencies will allow de-vendoring `Cargo.lock` again.

Forbidding git deps without `outputHashes` was added in #221716 (https://github.com/NixOS/nixpkgs/pull/221716/commits/4329de1264ecb7cca8709dc1984b86beb11bcc4e), which was *after* the last update to rust-synapse-compress-state in #184556. It only works ATM (ie before this PR) as the FOD is cached, ie
```
nix-build -A matrix-synapse-tools.rust-synapse-compress-state.cargoDeps
```
succeeds as it will be fetched from `cache.nixos.org`, but
```
nix-build -A matrix-synapse-tools.rust-synapse-compress-state.cargoDeps --check
```
fails with
```
ERROR: The Cargo.lock contains git dependencies
```
