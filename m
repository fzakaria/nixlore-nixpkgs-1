From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-pages: move to by-name, fix build
Date: Mon, 24 Feb 2025 15:28:21 +0000
Message-ID: <384774.c2678808806@nixpkgs.nixlore.dev>
In-Reply-To: <384774@nixpkgs.nixlore.dev>
References: <384774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384774#issuecomment-2678808806
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.0.20 builds but it's failing at runtime on missing cjs modules.
```

Error [ERR_MODULE_NOT_FOUND]: Cannot find module '/nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/codegen/elm-pages-codegen.cjs' imported from /nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/generator/src/generate-template-module-connector.js
    at finalizeResolution (node:internal/modules/esm/resolve:283:11)
    at moduleResolve (node:internal/modules/esm/resolve:952:10)
    at defaultResolve (node:internal/modules/esm/resolve:1188:11)
    at ModuleLoader.defaultResolve (node:internal/modules/esm/loader:542:12)
    at ModuleLoader.resolve (node:internal/modules/esm/loader:510:25)
    at ModuleLoader.getModuleJob (node:internal/modules/esm/loader:239:38)
    at ModuleLoader.import (node:internal/modules/esm/loader:472:34)
    at defaultImportModuleDynamicallyForModule (node:internal/modules/esm/utils:214:31)
    at importModuleDynamicallyCallback (node:internal/modules/esm/utils:253:12)
    at file:///nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/generator/src/generate-template-module-connector.js:72:29 {
  code: 'ERR_MODULE_NOT_FOUND',
  url: 'file:///nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/codegen/elm-pages-codegen.cjs'
}
file:///nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/generator/src/dev-server.js:40
    if (messages && messages[0] && !messages[0].startsWith("Failed to load url")) {
                                                ^

TypeError: messages[0].startsWith is not a function
    at console.error (file:///nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/generator/src/dev-server.js:40:49)
    at process.<anonymous> (file:///nix/store/g8fwy2bx3k81pl9bb8pfq4sajr8vhagv-elm-pages-3.0.20/lib/node_modules/elm-pages/generator/src/render.js:31:11)
    at process.emit (node:events:530:35)
    at emitUnhandledRejection (node:internal/process/promises:250:13)
    at throwUnhandledRejectionsMode (node:internal/process/promises:385:19)
    at processPromiseRejections (node:internal/process/promises:470:17)
    at process.processTicksAndRejections (node:internal/process/task_queues:96:32)

Node.js v20.18.3

```
