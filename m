From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: add packageJSON attribute to make npmDeps rebuild
Date: Fri, 02 May 2025 01:50:21 +0000
Message-ID: <403450.c2846126573@nixpkgs.nixlore.dev>
In-Reply-To: <403450@nixpkgs.nixlore.dev>
References: <403450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403450#issuecomment-2846126573
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there's cases where the toplevel derivation fails to build due to dependency issues.
```
error: builder for '/nix/store/wz3b9dylinlpj69hdp2ffx3651n9ky2j-zero-to-nix-javascript.drv' failed with exit code 1;
       last 25 log lines:
       > Validating consistency between /build/javascript/package-lock.json and /nix/store/g2nlylg8l219k37lyxzqcfng24qhwsbk-zero-to-nix-javascript-npm-deps/package-lock.json
       > 8c8
       > <         "vite": "^6.2.6"
       > ---
       > >         "vite": "^6.2.3"
       > 832,834c832,834
       > <       "version": "6.2.6",
       > <       "resolved": "https://registry.npmjs.org/vite/-/vite-6.2.6.tgz",
       > <       "integrity": "sha512-9xpjNl3kR4rVDZgPNdTL0/c6ao4km69a/2ihNQbcANz8RuCOK3hQBmLSJf3bRKVQjVMda+YvizNE8AwvogcPbw==",
       > ---
       > >       "version": "6.2.3",
       > >       "resolved": "https://registry.npmjs.org/vite/-/vite-6.2.3.tgz",
       > >       "integrity": "sha512-IzwM54g4y9JA/xAeBPNaDXiBF8Jsgl3VBQ2YQ/wOY6fyW3xMdSoltIV3Bo59DErdqdE6RxUfv8W69DvUorE4Eg==",
       > 836d835
       > <       "license": "MIT",
       >
       > ERROR: npmDepsHash is out of date
       >
       > The package-lock.json in src is not the same as the in /nix/store/g2nlylg8l219k37lyxzqcfng24qhwsbk-zero-to-nix-javascript-npm-deps.
       >
       > To fix the issue:
       > 1. Use `lib.fakeHash` as the npmDepsHash value
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the 'got: sha256-' value back into the npmDepsHash field
       >
       For full logs, run:
         nix log /nix/store/wz3b9dylinlpj69hdp2ffx3651n9ky2j-zero-to-nix-javascript.drv
```
Ideally, if it's able to know there's an issue here then the dependencies should be rebuilt so it's easier to get the new hash.
