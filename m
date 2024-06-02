From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sun, 02 Jun 2024 05:04:59 +0000
Message-ID: <302759.c2143699073@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2143699073
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thank you for working on this! Question, how can we use `playwright-test` with this patch? Before, in a `nix-shell -p playwright-test`, we could put `import { test } from "@playwright/test";` in a `.test.ts` file and then run it with `playwright test`. However, that now causes a `MODULE_NOT_FOUND` error (`Error: Cannot find module '@playwright/test'`).

Can you try `import { test } from "playwright/test";` instead?

`@playwright/test` now is just a wrapper around `playwright` package https://github.com/microsoft/playwright/blob/main/packages/playwright-test/index.js.
I don't know playwright's authors plan but it looks like `@playwright/test` can be replaced with `playwright/test` in the future.

The test package is easy to build, but i'm not sure how useful is it in the nix context:

```
  playwright-test = stdenv.mkDerivation (finalAttrs: {
    pname = "playwright-test";
    inherit (playwright) version src;

    buildInputs = [ nodejs ];
    installPhase = ''
      runHook preInstall

      mkdir -p "$out/node_modules"
      cp -r ${src}/packages/playwright-test/* "$out"
      cp -r ${playwright} "$out/node_modules/playwright"

      runHook postInstall
    '';
  });
```

Another option is to try to bundle `@playwright/test` with `playwright` package.
