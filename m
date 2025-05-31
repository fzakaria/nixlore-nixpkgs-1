From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-02-03 -> 0-unstable-2025-05-31
Date: Sat, 31 May 2025 11:15:21 +0000
Message-ID: <410411.rc2117722669@nixpkgs.nixlore.dev>
In-Reply-To: <410411.rc2117690648@nixpkgs.nixlore.dev>
References: <410411@nixpkgs.nixlore.dev> <410411.rc2117690648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410411#discussion_r2117722669
X-GitHub-Login: FliegendeWurst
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

Alright it seems the error is not relevant.
```
total 9948
-rw-r--r-- 1 arne users  149708 2025-05-31 13:14 maintainers.json
-rw-r--r-- 1 arne users  802250 2025-05-31 13:14 radar-rules.js
-rw-r--r-- 1 arne users 1010221 2025-05-31 13:14 radar-rules.json
-rw-r--r-- 1 arne users 4104476 2025-05-31 13:14 routes.js
-rw-r--r-- 1 arne users 4110235 2025-05-31 13:14 routes.json
```
