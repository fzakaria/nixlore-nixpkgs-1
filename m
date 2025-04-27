From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sun, 27 Apr 2025 12:05:26 +0000
Message-ID: <402024.c2833424311@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2833424311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #402251 I'm now missing rimraf, apparently. This is a dev dependency of the [matrix-js-sdk](https://github.com/matrix-org/matrix-js-sdk/blob/6ec200adcff2dd973b64485c238405a377bb7b91/package.json#L121).

```
❯ cat xfs-8c566613/pack.log 
Packing matrix-js-sdk@https://github.com/matrix-org/matrix-js-sdk.git#commit=19b1b901f575755d29d1fe03ca48cbf7c1cae05c from sources
Using Yarn Classic for bootstrap. Reason: "__metadata" key not found in yarn.lock, must be a Yarn classic lockfile

yarn pack v1.22.22
warning ../../../package.json: No license field
$ yarn build
yarn run v1.22.22
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning ../../../package.json: No license field
$ yarn build:dev
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning ../../../package.json: No license field
$ yarn clean && git rev-parse HEAD > git-revision.txt && yarn build:compile && yarn build:types
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning ../../../package.json: No license field
$ rimraf lib
/bin/sh: rimraf: not found
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/pack for documentation about this command.
```
