From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Fri, 31 May 2024 07:02:20 +0000
Message-ID: <314279.c2141353745@nixpkgs.nixlore.dev>
In-Reply-To: <314279@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#issuecomment-2141353745
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also playing around with the RCs of 7.2.0 and noticed that we may need to find a different approach (stop parsing `MODULE.bazel.lock`), since it no longer contains all the required info.

Some module extensions no longer show up in the lockfile if they are marked as reproducible ([example](https://github.com/bazelbuild/bazel/commit/84525a0c142482e91ffba1df497f572b8577b90a#diff-ae888452fd6b0b69f2f29dd1e29430c0f3f59f8b68b313f120b62b855c5f9fe0), [upstream change](https://github.com/bazelbuild/rules_java/commit/ef50aab41802533f1f4fdd4766e146e4fe0963b8)). Also, some required external dependencies are now recorded in `source.json` files that are hash pinned in the lockfile: https://github.com/bazelbuild/bazel/pull/22296
This means we would have to vendor all referenced `source.json` files in nixpkgs (to work around import from derivation).

I would like to discuss alternatives in some appropriate channel. Any suggestions? Probably either a forum or matrix channel.

My ideas for solving this are:

- run bazel fetch / vendor / build outside the sandbox (with internet access) and record what http requests are made (using `--experimental_remote_downloader` with a custom-built download proxy that logs all requests) and create our own list of dependencies. Commit this dependency list in nixpkgs (similar to `src-deps.json` in bazel_6 and older). This solution allows for fine-grained deduplication, since we can still generate individual `fetchurl` derivations.
- run bazel fetch / vendor as part of a fixed output derivation that consists of the repository cache (the vendor command is currently being reworked to ensure it is good enough to download everything required for air-gapped builds: [1](https://github.com/bazelbuild/bazel/issues/19563), [2](https://github.com/bazelbuild/bazel/issues/22554)). This solution is not fine-grained by default, since it creates one large derivation containing all dependencies and thus preventing deduplication. On the plus side, this may reduce the maintenance burden within nixpkgs, since the vendor mode is an advertised feature of bazel.
