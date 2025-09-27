From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sat, 27 Sep 2025 10:09:51 +0000
Message-ID: <417048.c3341471575@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3341471575
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to shebangs and other references to nodejs in the node_modules inside app.asar:

```
$ grep -lr /nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0 
node_modules/rimraf/bin.js
node_modules/tar/node_modules/mkdirp/bin/cmd.js
node_modules/make-dir/node_modules/semver/bin/semver.js
node_modules/node-addon-api/tools/conversion.js
node_modules/prebuild-install/bin.js
node_modules/mkdirp/bin/cmd.js
node_modules/color-support/bin.js
node_modules/rc/cli.js
node_modules/glob/dist/esm/bin.mjs
node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp
node_modules/which/bin/node-which
node_modules/nopt/bin/nopt.js
node_modules/semver/bin/semver.js
node_modules/sqlite3/node_modules/node-gyp/bin/node-gyp.js
node_modules/sqlite3/build-tmp-napi-v6/Makefile
node_modules/sqlite3/build-tmp-napi-v6/config.gypi

$ grep -lr /nix/store/1x276grqkqal97vbf7xrna218jr2kv84-nodejs-22.19.0-source 
node_modules/sqlite3/build-tmp-napi-v6/Makefile
node_modules/sqlite3/build-tmp-napi-v6/config.gypi
```

I'm looking into if it's possible to eliminate those. The AppImage ships those as well, but does seem to work fine without nodejs after all.
