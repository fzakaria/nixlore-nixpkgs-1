From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Mon, 05 May 2025 19:37:03 +0000
Message-ID: <404423.r2815815401@nixpkgs.nixlore.dev>
In-Reply-To: <404423@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#pullrequestreview-2815815401
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for picking up this package!

For me running the binary fails, it could very well be my fault as I haven't really read the docs, this is what I tried:
- copy https://raw.githubusercontent.com/ether/etherpad-lite/056e777539dc9b5ef7db965740965b0f49ac388e/settings.json.template to `etherpad-settings.json` without modifying it
- `nix run .#etherpad-lite -- --settings etherpad-settings.json --credentials etherpad-credentials.json --sessionkey etherpad-sessionkey.txt`
- observe runtime error

runtime error```console
[2025-05-05T21:35:08.188] [INFO] settings - All relative paths will be interpreted relative to the identified Etherpad base dir: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib
[2025-05-05T21:35:08.190] [WARN] settings - No settings file found in /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/etherpad-settings.json. Continuing using defaults!
[2025-05-05T21:35:08.190] [INFO] settings - No credentials file found in /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/etherpad-credentials.json. Ignoring.
[2025-05-05T21:35:08.191] [WARN] settings - loglevel: INFO
[2025-05-05T21:35:08.191] [WARN] settings - logLayoutType: colored
[2025-05-05T21:35:08.191] [WARN] settings - No "skinName" parameter found. Please check out settings.json.template and update your settings.json. Falling back to the default "colibris".
[2025-05-05T21:35:08.191] [INFO] settings - Using skin "colibris" in dir: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/static/skins/colibris
[2025-05-05T21:35:08.191] [WARN] settings - File location: /nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/var/rusty.db
[2025-05-05T21:35:08.192] [INFO] settings - Random string used for versioning assets: d710bcc3
[2025-05-05T21:35:09.014] [INFO] server - Starting Etherpad...
[2025-05-05T21:35:09.056] [ERROR] server - Error occurred while starting Etherpad
[2025-05-05T21:35:09.057] [ERROR] server - Metrics at time of fatal error:
{
  "httpStartTime": 0,
  "memoryUsage": 225120256,
  "memoryUsageHeap": 82439976
}
[2025-05-05T21:35:09.057] [ERROR] server - Error: Storage(Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }))
    at Rusty_db.init (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:343232:19)
    at Database.init (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:267:30)
    at Database.init (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/ueberdb2@5.0.6/node_modules/ueberdb2/dist/index.js:343317:24)
    at Object.exports.init (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/db/DB.ts:41:20)
    at Object.exports.start (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/server.ts:169:14)
    at err (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/server.ts:310:38)
    at Object.<anonymous> (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/src/node/server.ts:313:61)
    at Module._compile (node:internal/modules/cjs/loader:1554:14)
    at Object.transformer (/nix/store/yxjfirvdsaq5hx1cjq4armwxkqsj18np-etherpad-lite-2.3.0/lib/node_modules/.pnpm/tsx@4.19.3/node_modules/tsx/dist/register-DCnOAxY2.cjs:2:1186)
    at Module.load (node:internal/modules/cjs/loader:1289:32)
    at Function._load (node:internal/modules/cjs/loader:1108:12)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:170:5)
    at node:internal/main/run_main_module:36:49
[2025-05-05T21:35:09.058] [INFO] server - Exiting...
[2025-05-05T21:35:09.058] [INFO] server - Waiting for Node.js to exit...
[2025-05-05T21:35:09.063] [INFO] plugins - pnpm --version: 9.15.9
```
Please squash your commits into a single one.
