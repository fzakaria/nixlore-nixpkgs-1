From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-02-03 -> 0-unstable-2025-05-31
Date: Sat, 31 May 2025 11:06:32 +0000
Message-ID: <410411.rc2117710561@nixpkgs.nixlore.dev>
In-Reply-To: <410411.rc2117690648@nixpkgs.nixlore.dev>
References: <410411@nixpkgs.nixlore.dev> <410411.rc2117690648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410411#discussion_r2117710561
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/0002-fix-network-call.patch b/pkgs/by-name/rs/rsshub/0002-fix-network-call.patch
> @@ -0,0 +1,18 @@
> [...]
> + import { getCurrentPath } from '../../lib/utils/helpers';
> + const __dirname = getCurrentPath(import.meta.url);
> +@@ -73,3 +74,5 @@ fs.writeFileSync(path.join(__dirname, '../../assets/build/radar-rules.js'), `(${
> + fs.writeFileSync(path.join(__dirname, '../../assets/build/maintainers.json'), JSON.stringify(maintainers, null, 2));
> + fs.writeFileSync(path.join(__dirname, '../../assets/build/routes.json'), JSON.stringify(namespaces, null, 2));
> + fs.writeFileSync(path.join(__dirname, '../../assets/build/routes.js'), `export default ${JSON.stringify(namespaces, null, 2)}`.replaceAll(/"module": "(.*)"\n/g, `"module": $1\n`));
> ++
> ++exit(0);

yes, built with and without this patch enabled

Expand/collapse
to be exact
- with this patch
- without this patch and sandbox disabled
```console
$ diff -r build build-prev

$ command ls -Rl --time-style=long-iso
.:
total 0
drwxr-xr-x 1 rithvij users 148 2025-05-31 16:15 build
drwxr-xr-x 1 rithvij users 148 2025-05-31 16:12 build-prev

./build:
total 9948
-rw-r--r-- 1 rithvij users  149708 2025-05-31 16:15 maintainers.json
-rw-r--r-- 1 rithvij users  802250 2025-05-31 16:15 radar-rules.js
-rw-r--r-- 1 rithvij users 1010221 2025-05-31 16:15 radar-rules.json
-rw-r--r-- 1 rithvij users 4104476 2025-05-31 16:15 routes.js
-rw-r--r-- 1 rithvij users 4110235 2025-05-31 16:15 routes.json

./build-prev:
total 9948
-rw-r--r-- 1 rithvij users  149708 2025-05-31 16:12 maintainers.json
-rw-r--r-- 1 rithvij users  802250 2025-05-31 16:12 radar-rules.js
-rw-r--r-- 1 rithvij users 1010221 2025-05-31 16:12 radar-rules.json
-rw-r--r-- 1 rithvij users 4104476 2025-05-31 16:12 routes.js
-rw-r--r-- 1 rithvij users 4110235 2025-05-31 16:12 routes.json
```
