From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22: 22.4.1 -> 22.5.1
Date: Fri, 19 Jul 2024 02:40:22 +0000
Message-ID: <327967.rc1683702758@nixpkgs.nixlore.dev>
In-Reply-To: <327967@nixpkgs.nixlore.dev>
References: <327967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327967#discussion_r1683702758
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/use-correct-env-in-tests-v22.patch b/pkgs/development/web/nodejs/use-correct-env-in-tests-v22.patch
> @@ -0,0 +1,24 @@
> +`/usr/bin/env` is not available.
> +
> +--- old/test/common/assertSnapshot.js
> ++++ new/test/common/assertSnapshot.js
> +@@ -81,2 +81,2 @@ async function spawnAndAssert(filename, transform = (x) => x, { tty = false, ...
> +-  const executable = tty ? path.join(__dirname, '../..', 'tools/pseudo-tty.py') : process.execPath;
> +-  const args = tty ? [process.execPath, ...flags, filename] : [...flags, filename];
> ++  const executable = tty ? 'python3' : process.execPath;

```js
const python = process.env.PYTHON || (common.isWindows ? 'python' : 'python3')
```
E.g. see https://github.com/nodejs/node/blob/c0c7e866dc2bed108290a514fdd50db3c886c84f/test/parallel/test-child-process-set-blocking.js#L28

Also, would it make sense to upstream this entire patch (along with `./bin-sh-node-run-v22.patch`)?
