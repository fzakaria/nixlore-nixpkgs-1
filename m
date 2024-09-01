From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.9 -> 1.10.0
Date: Sun, 01 Sep 2024 17:29:28 +0000
Message-ID: <338849.c2323434340@nixpkgs.nixlore.dev>
In-Reply-To: <338849@nixpkgs.nixlore.dev>
References: <338849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338849#issuecomment-2323434340
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like node-sqlite3 changed the install
```diff
diff package.json.1 package.json.3 
4c4
<   "version": "5.1.7",
---
>   "version": "5.1.6",
10a11,15
>     "module_name": "node_sqlite3",
>     "module_path": "./lib/binding/napi-v{napi_build_version}-{platform}-{libc}-{arch}",
>     "host": "https://github.com/TryGhost/node-sqlite3/releases/download/",
>     "remote_path": "v{version}",
>     "package_name": "napi-v{napi_build_version}-{platform}-{libc}-{arch}.tar.gz",
17d21
<     "Daniel Lockyer <hi@daniellockyer.com>",
47,49c51,52
<     "bindings": "^1.5.0",
<     "node-addon-api": "^7.0.0",
<     "prebuild-install": "^7.1.1",
---
>     "@mapbox/node-pre-gyp": "^1.0.0",
>     "node-addon-api": "^4.2.0",
53,55c56,58
<     "eslint": "8.56.0",
<     "mocha": "10.2.0",
<     "prebuild": "12.1.0"
---
>     "eslint": "6.8.0",
>     "mocha": "7.2.0",
>     "node-pre-gyp-github": "1.4.4"
69,73c72,77
<     "install": "prebuild-install -r napi || node-gyp rebuild",
<     "prebuild": "prebuild --runtime napi --all --verbose",
<     "rebuild": "node-gyp rebuild",
<     "upload": "prebuild --verbose --prerelease",
<     "test": "node test/support/createdb.js && mocha -R spec --timeout 480000"
---
>     "build": "node-pre-gyp build",
>     "build:debug": "node-pre-gyp build --debug",
>     "install": "node-pre-gyp install --fallback-to-build",
>     "pretest": "node test/support/createdb.js",
>     "test": "mocha -R spec --timeout 480000",
>     "pack": "node-pre-gyp package"
```
Pretty sure this means https://github.com/NixOS/nixpkgs/blob/47b4f7af83665de07d88085f29ee390b99d57e12/pkgs/servers/web-apps/hedgedoc/default.nix#L77 has to be changed
