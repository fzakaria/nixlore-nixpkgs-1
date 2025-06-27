From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.3.0 -> 2.3.2
Date: Fri, 27 Jun 2025 21:29:53 +0000
Message-ID: <420603.c3014391233@nixpkgs.nixlore.dev>
In-Reply-To: <420603@nixpkgs.nixlore.dev>
References: <420603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420603#issuecomment-3014391233
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:
```
[2025-06-27T23:27:42.771] [ERROR] server - Error occurred while starting Etherpad
[2025-06-27T23:27:42.771] [ERROR] server - Metrics at time of fatal error:
{
  "httpStartTime": 0,
  "memoryUsage": 236072960,
  "memoryUsageHeap": 85141616
}
[2025-06-27T23:27:42.772] [ERROR] server - Error: Storage(Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }))
    at Rusty_db.init (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@5.0.14/node_modules/ueberdb2/dist/index.js:343974:19)
    at Database.init (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@5.0.14/node_modules/ueberdb2/dist/index.js:267:30)
    at Database.init (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/node_modules/.pnpm/ueberdb2@5.0.14/node_modules/ueberdb2/dist/index.js:344060:24)
    at Object.exports.init (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/src/node/db/DB.ts:41:20)
    at Object.exports.start (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/src/node/server.ts:173:14)
    at err (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/src/node/server.ts:314:38)
    at Object.<anonymous> (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/src/node/server.ts:317:61)
    at Module._compile (node:internal/modules/cjs/loader:1730:14)
    at Object.transformer (/nix/store/nfg1bv04nr5d537cpi1rwhz83rsnq2y1-etherpad-lite-2.3.2/lib/etherpad-lite/node_modules/.pnpm/tsx@4.20.3/node_modules/tsx/dist/register-D46fvsV_.cjs:3:1104)
    at Module.load (node:internal/modules/cjs/loader:1465:32)
    at Function._load (node:internal/modules/cjs/loader:1282:12)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:235:24)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:171:5)
    at node:internal/main/run_main_module:36:49
```
... but I also get this with `nix run nixpkgs#etherpad-lite`, am I using the software incorrectly or is there a bug in the package?
