From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: resolve symlinks when copying node_modules
Date: Thu, 12 Dec 2024 00:38:16 +0000
Message-ID: <333759.c2537492331@nixpkgs.nixlore.dev>
In-Reply-To: <333759@nixpkgs.nixlore.dev>
References: <333759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333759#issuecomment-2537492331
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're here fixing the hook for multi-package workspaces, can you also fix this line near the top of the file?

```bash
local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
```

That always reads the `package.json` from the top level of the source tree, instead of the `package.json` that corresponds to the workspace being installed. I think it probably should be:

```bash
local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' "${npmWorkspace-.}/package.json")"
```

With the current hook and this PR, building the workspace `child` in a package `parent` with a source tree like this:

```
parent/parent.js
parent/package.json
parent/child/child.js
parent/child/package.json
```

would result in the output containing

```
$out/lib/node_modules/parent/child.js
$out/lib/node_modules/parent/node_modules/parent/parent.js
```
