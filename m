From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22: 22.4.1 -> 22.5.1
Date: Fri, 19 Jul 2024 10:02:19 +0000
Message-ID: <327967.rc1684154131@nixpkgs.nixlore.dev>
In-Reply-To: <327967.rc1683702758@nixpkgs.nixlore.dev>
References: <327967@nixpkgs.nixlore.dev> <327967.rc1683702758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327967#discussion_r1684154131
X-GitHub-Login: aduh95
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

Note that `isWindows` check is not necessary because of https://github.com/nodejs/node/blob/87598d4b63ef2c827a2bebdfa0f1540c35718519/test/common/assertSnapshot.js#L76-L79
