From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.16.1 -> 4.18.0
Date: Mon, 30 Oct 2023 19:56:10 +0000
Message-ID: <264431.c1785939767@nixpkgs.nixlore.dev>
In-Reply-To: <264431@nixpkgs.nixlore.dev>
References: <264431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264431#issuecomment-1785939767
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@code-asher hi, for some reason no matter how hard I try the `yarn release` command at the end wants to download a package from the outside world breaking the build.
do you know how I could suppress that behaviour?

```$ ./ci/build/build-release.sh --offline --ignore-scripts
npm notice created a lockfile as npm-shrinkwrap.json with version 3
npm notice created a lockfile as npm-shrinkwrap.json with version 3
npm notice created a lockfile as npm-shrinkwrap.json with version 3
Done in 2.26s.
buildPhase completed in 21 minutes 36 seconds
glibPreInstallPhase
installing
yarn install v1.22.19
info No lockfile found.
warning npm-shrinkwrap.json found. This will not be updated or respected. See https://yarnpkg.com/en/docs/migrating-from-npm for more information.
[1/5] Validating package.json...
[2/5] Resolving packages...
warning Resolution field "qs@6.9.7" is incompatible with requested version "qs@6.7.0"
warning Resolution field "qs@6.9.7" is incompatible with requested version "qs@6.7.0"
[3/5] Fetching packages...
[] 0/534[4/5] Linking dependencies...
[] 534/534[] 0/187[] 0/1973[] 1082/1973[] 0/351[5/5] Building fresh packages...
[] 351/351success Saved lockfile.
$ sh ./postinstall.sh
Installing Code dependencies...
User agent: yarn/1.22.19 npm/? node/v18.18.2 linux x64
yarn install v1.22.19
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
info No lockfile found.
warning npm-shrinkwrap.json found. This will not be updated or respected. See https://yarnpkg.com/en/docs/migrating-from-npm for more information.
[1/4] Resolving packages...
error An unexpected error occurred: "https://registry.yarnpkg.com/@microsoft%2f1ds-core-js: getaddrinfo EAI_AGAIN registry.yarnpkg.com".
info If you think this is a bug, please open a bug report with the information provided in "/nix/store/jp2sf4iz2cpbggak1h5aapx2mzbbc9wn-code-server-4.18.0/libexec/code-server/lib/vscode/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
You may not have the required dependencies to build the native modules.
Please see https://github.com/coder/code-server/blob/main/docs/npm.md
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
````
