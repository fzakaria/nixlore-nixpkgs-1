From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sun, 27 Apr 2025 13:45:16 +0000
Message-ID: <402024.c2833467344@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2833467344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...or just create a fake rimraf binary in the PATH

Tried that, and right after it expects the git dependency to be an actual git repository.
```
➤ YN0000: · Yarn 4.9.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 217ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0002: │ element-call@workspace:. doesn't provide @babel/eslint-parser (p727fb), requested by eslint-plugin-matrix-org.
➤ YN0002: │ element-call@workspace:. doesn't provide @babel/eslint-plugin (pe27ef), requested by eslint-plugin-matrix-org.
➤ YN0002: │ element-call@workspace:. doesn't provide eslint-plugin-jest (p188e3), requested by eslint-plugin-matrix-org.
➤ YN0002: │ element-call@workspace:. doesn't provide tslib (p17c88), requested by @livekit/components-core and other dependencies.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT Packing matrix-js-sdk@https://github.com/matrix-org/matrix-js-sdk.git#commit=19b1b901f575755d29d1fe03ca48cbf7c1cae05c from sources
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT Using Yarn Classic for bootstrap. Reason: "__metadata" key not found in yarn.lock, must be a Yarn classic lockfile
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT 
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT 
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT yarn pack v1.22.22
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning ../../../package.json: No license field
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT $ yarn build
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT yarn run v1.22.22
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning ../../../package.json: No license field
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT $ yarn build:dev
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning ../../../package.json: No license field
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT $ yarn clean && git rev-parse HEAD > git-revision.txt && yarn build:compile && yarn build:types
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR warning ../../../package.json: No license field
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT $ rimraf lib
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR fatal: not a git repository (or any parent up to mount point /)
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR error Command failed with exit code 128.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR error Command failed with exit code 128.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDERR error Command failed with exit code 128.
➤ YN0000: │ /build/source/.yarn/checkouts/19b1b901f575755d29d1fe03ca48cbf7c1cae05c STDOUT info Visit https://yarnpkg.com/en/docs/cli/pack for documentation about this command.
➤ YN0058: │ matrix-js-sdk@https://github.com/matrix-org/matrix-js-sdk.git#commit=19b1b901f575755d29d1fe03ca48cbf7c1cae05c: Packing the package failed (exit code 128, logs can be found here: /build/xfs-a5b784c2/pack.log)
```
