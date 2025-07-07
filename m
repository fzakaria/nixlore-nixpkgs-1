From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrangler: build failed on aarch64 darwin
Date: Mon, 07 Jul 2025 04:30:34 +0000
Message-ID: <423082.c3043442777@nixpkgs.nixlore.dev>
In-Reply-To: <423082@nixpkgs.nixlore.dev>
References: <423082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423082#issuecomment-3043442777
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw some errors but the package built successfully
```

/nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/lib/fixtures/pages-simple-assets/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/sh"
/nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/lib/fixtures/pages-simple-assets/node_modules/.bin/wrangler2: interpreter directive changed from "#!/bin/sh" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S) in  /nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/lib /nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/bin
fixupPhase completed in 7 minutes 38 seconds
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 4.22.0 in the output of the command /nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/bin/wrangler --help
wrangler

COMMANDS
  wrangler docs [search..]        📚 Open Wrangler's command documentation in your browser

  wrangler init [name]            📥 Initialize a basic Worker
  wrangler dev [script]           👂 Start a local server for developing your Worker
  wrangler deploy [script]        🆙 Deploy a Worker to Cloudflare
  wrangler deployments            🚢 List and view the current and past deployments for your Worker
  wrangler rollback [version-id]  🔙 Rollback a deployment for a Worker
  wrangler versions               🫧  List, view, upload and deploy Versions of your Worker to Cloudflare
  wrangler triggers               🎯 Updates the triggers of your current deployment [experimental]
  wrangler delete [script]        🗑  Delete a Worker from Cloudflare
  wrangler tail [worker]          🦚 Start a log tailing session for a Worker
  wrangler secret                 🤫 Generate a secret that can be referenced in a Worker
  wrangler types [path]           📝 Generate types from your Worker configuration

  wrangler kv                     🗂️  Manage Workers KV Namespaces
  wrangler queues                 🇶  Manage Workers Queues
  wrangler r2                     📦 Manage R2 buckets & objects
  wrangler d1                     🗄  Manage Workers D1 databases
  wrangler vectorize              🧮 Manage Vectorize indexes
  wrangler hyperdrive             🚀 Manage Hyperdrive databases
  wrangler cert                   🪪 Manage client mTLS certificates and CA certificate chains used for secured connections [open-beta]
  wrangler pages                  ⚡️ Configure Cloudflare Pages
  wrangler mtls-certificate       🪪  Manage certificates used for mTLS connections
  wrangler pubsub                 📮 Manage Pub/Sub brokers [private beta]
  wrangler dispatch-namespace     🏗️  Manage dispatch namespaces
  wrangler ai                     🤖 Manage AI models
  wrangler secrets-store          🔐 Manage the Secrets Store [alpha]
  wrangler workflows              🔁 Manage Workflows
  wrangler pipelines              🚰 Manage Cloudflare Pipelines [open-beta]
  wrangler login                  🔓 Login to Cloudflare
  wrangler logout                 🚪 Logout from Cloudflare
  wrangler whoami                 🕵️  Retrieve your user information

GLOBAL FLAGS
  -c, --config   Path to Wrangler configuration file  [string]
      --cwd      Run as if Wrangler was started in the specified directory instead of the current working directory  [string]
  -e, --env      Environment to use for operations, and for selecting .env and .dev.vars files  [string]
  -h, --help     Show help  [boolean]
  -v, --version  Show version number  [boolean]

Please report any issues to https://github.com/cloudflare/workers-sdk/issues/new/choose
✘ [ERROR] Failed to write to log file Error: EPERM: operation not permitted, mkdir '/var/empty/Library'

      at async mkdir (node:internal/fs/promises:852:10)
      at async ensureDirectoryExists ({{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28904:3)
      at async {{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28952:7
      at async Mutex.runWith ({{storeDir}}/lib/packages/miniflare/dist/src/index.js:2197:48)
      at async appendToDebugLogFile ({{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28950:3) {
    errno: -1,
    code: 'EPERM',
    syscall: 'mkdir',
    path: '/var/empty/Library'
  }


✘ [ERROR] Would have written:

  --- 2025-07-07T04:28:56.087Z debug
  🪵  Writing logs to "/var/empty/Library/Preferences/.wrangler/logs/wrangler-2025-07-07_04-28-55_997.log"
  ---



🪵  Logs were written to "/var/empty/Library/Preferences/.wrangler/logs/wrangler-2025-07-07_04-28-55_997.log"
Successfully managed to find version 4.22.0 in the output of the command /nix/store/mw25zpkwdzfwacn6gqjfskdczyvj10f7-wrangler-4.22.0/bin/wrangler --version
4.22.0
✘ [ERROR] Failed to write to log file Error: EPERM: operation not permitted, mkdir '/var/empty/Library'

      at async mkdir (node:internal/fs/promises:852:10)
      at async ensureDirectoryExists ({{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28904:3)
      at async {{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28952:7
      at async Mutex.runWith ({{storeDir}}/lib/packages/miniflare/dist/src/index.js:2197:48)
      at async appendToDebugLogFile ({{storeDir}}/lib/packages/wrangler/wrangler-dist/cli.js:28950:3) {
    errno: -1,
    code: 'EPERM',
    syscall: 'mkdir',
    path: '/var/empty/Library'
  }


✘ [ERROR] Would have written:

  --- 2025-07-07T04:28:56.750Z debug
  🪵  Writing logs to "/var/empty/Library/Preferences/.wrangler/logs/wrangler-2025-07-07_04-28-56_693.log"
  ---



🪵  Logs were written to "/var/empty/Library/Preferences/.wrangler/logs/wrangler-2025-07-07_04-28-56_693.log"
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing

```
