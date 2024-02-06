From: "WessellUrdata" <WessellUrdata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pairdrop: 1.7.6 -> 1.10.10
Date: Tue, 06 Feb 2024 03:02:47 +0000
Message-ID: <282200.c1928697947@nixpkgs.nixlore.dev>
In-Reply-To: <282200@nixpkgs.nixlore.dev>
References: <282200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282200#issuecomment-1928697947
X-GitHub-Login: WessellUrdata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't work. Running the two binaries in the latest build, `pairdrop` and `.pairdrop-wrapped`, yield the following error message:

```bash
[tim@wessell:/nix/store/z5a1xp9li4mn106kxngijab1a6qw2mkg-pairdrop-1.10.6/bin]$ ./pairdrop 
node:internal/modules/cjs/loader:1147
  throw err;
  ^

Error: Cannot find module '/nix/store/z5a1xp9li4mn106kxngijab1a6qw2mkg-pairdrop-1.10.6/lib/index.js'
    at Module._resolveFilename (node:internal/modules/cjs/loader:1144:15)
    at Module._load (node:internal/modules/cjs/loader:985:27)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:135:12)
    at node:internal/main/run_main_module:28:49 {
  code: 'MODULE_NOT_FOUND',
  requireStack: []
}

Node.js v20.11.0

[tim@wessell:/nix/store/z5a1xp9li4mn106kxngijab1a6qw2mkg-pairdrop-1.10.6/bin]$ ./.pairdrop-wrapped 
node:internal/modules/cjs/loader:1147
  throw err;
  ^

Error: Cannot find module '/nix/store/z5a1xp9li4mn106kxngijab1a6qw2mkg-pairdrop-1.10.6/bin/index.js'
    at Module._resolveFilename (node:internal/modules/cjs/loader:1144:15)
    at Module._load (node:internal/modules/cjs/loader:985:27)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:135:12)
    at node:internal/main/run_main_module:28:49 {
  code: 'MODULE_NOT_FOUND',
  requireStack: []
}

Node.js v20.11.0
```

`index.js` does not exist in either `./bin` or `./lib` directories.

Tested on NixOS 23.11.3920.25e3d4c0d359 (Tapir)
