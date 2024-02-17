From: "lafeychine" <lafeychine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: Add --display=short build flag
Date: Sat, 17 Feb 2024 11:18:58 +0000
Message-ID: <289351.c1949940830@nixpkgs.nixlore.dev>
In-Reply-To: <289351@nixpkgs.nixlore.dev>
References: <289351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289351#issuecomment-1949940830
X-GitHub-Login: lafeychine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main use case is to inspect the log during the build, especially on long builds where `nix` is currently silent and appears to be hanging.

For Coq projects, the point is to output as much information during the build as for `coq_makefile` projects, whereas `dune` projects are currently completely silent.
This is even more important for Coq projects to produce some information for the end user or even the CIs, where the build can take hours.

If the logs are considered to be clutter, it is easier for the end user not to see the logs (`--no-build-output`) than to override the `dune`/`coq` build process.

For the generated mass rebuild, it is expected that this PR will only be merged when a major release of `ocaml`/`coq` is made, where a mass rebuild is required anyway.

Feel free to tell me if you think this is just a local use case.
