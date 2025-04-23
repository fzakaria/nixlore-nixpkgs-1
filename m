From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: don't use mkYarnPackage, bump nodejs
Date: Wed, 23 Apr 2025 07:35:13 +0000
Message-ID: <400952.c2823342284@nixpkgs.nixlore.dev>
In-Reply-To: <400952@nixpkgs.nixlore.dev>
References: <400952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400952#issuecomment-2823342284
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on my server with
```
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]: node:fs:449
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     return binding.readFileUtf8(path, stringToFlags(options.flag));
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:                    ^
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]: Error: ENOENT: no such file or directory, open '/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/config/slack-config-schema.yaml'
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Object.readFileSync (node:fs:449:20)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at ConfigValidator.loadFromFile (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/node_modules/matrix-appservice-bridge/lib/components/config-validator.js:87:50)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at ConfigValidator.fromSchemaFile (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/node_modules/matrix-appservice-bridge/lib/components/config-validator.js:94:52)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Cli.loadConfig (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/node_modules/matrix-appservice-bridge/lib/components/cli.js:182:60)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Cli.assignConfigFile (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/node_modules/matrix-appservice-bridge/lib/components/cli.js:168:29)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Cli.run (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/node_modules/matrix-appservice-bridge/lib/components/cli.js:160:14)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Object.<anonymous> (/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/lib/app.js:101:5)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Module._compile (node:internal/modules/cjs/loader:1529:14)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Module._extensions..js (node:internal/modules/cjs/loader:1613:10)
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:     at Module.load (node:internal/modules/cjs/loader:1275:32) {
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:   errno: -2,
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:   code: 'ENOENT',
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:   syscall: 'open',
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]:   path: '/nix/store/6r8wi56wldkxfghfwiypznfznl1jjz5r-matrix-appservice-slack-2.1.2/libexec/matrix-appservice-slack/config/slack-config-schema.yaml'
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]: }
Apr 23 09:32:42 marabethia matrix-appservice-slack-start[189096]: Node.js v20.19.0
```
