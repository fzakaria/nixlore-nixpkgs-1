From: "kczulko" <kczulko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Tue, 01 Oct 2024 12:23:24 +0000
Message-ID: <344604.c2385636501@nixpkgs.nixlore.dev>
In-Reply-To: <344604@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#issuecomment-2385636501
X-GitHub-Login: kczulko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dephiros @Deliganli 

I've managed to run your derivation. However to get rid of ENOTCACHED  (or whatever it is) related error with xmldom package, I had to remove package-lock.json file and regenerate it with `npm install`. This might be related to some inconsistency within package-lock.json file, e.g. like [here](https://github.com/NixOS/nixpkgs/issues/246586#issuecomment-1662534769). Probably patch for package-lock.json is required here. To sum up:

1. Checkout latests gsts.
2. Remove package-lock.json
3. Run `npm install` to generate a brand new package-lock.json file.
4. Add `dontNpmBuild = true;` since there's no build script.

It works on my machine :)

```bash
...
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/k5inwzpp6a0295pd3nfckk9hq8wmifhz-nodejs-20.15.1/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/k5inwzpp6a0295pd3nfckk9hq8wmifhz-nodejs-20.15.1/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing npmInstallHook

up to date, audited 211 packages in 670ms

43 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Finished npmInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1f3qhmyjqx9yj8dm02qpab2qr5xcsafk-gsts-5.0.4
checking for references to /build/ in /nix/store/1f3qhmyjqx9yj8dm02qpab2qr5xcsafk-gsts-5.0.4...
patching script interpreter paths in /nix/store/1f3qhmyjqx9yj8dm02qpab2qr5xcsafk-gsts-5.0.4
/nix/store/1f3qhmyjqx9yj8dm02qpab2qr5xcsafk-gsts-5.0.4/lib/node_modules/gsts/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/k5inwzpp6a0295pd3nfckk9hq8wmifhz-nodejs-20.15.1/bin/node"

[nix-shell:~/Projects/kczulko/test/gsts]$ gsts --help
gsts

Commands:
  index.js console  Authenticate via SAML and open Amazon AWS console in the default browser

Options:
      --help                               Show help                                                                                         [boolean]
      --version                            Show version number                                                                               [boolean]
      --aws-profile                        AWS profile name to associate credentials with                                                   [required]
      --aws-role-arn                       AWS role ARN to authenticate with
      --aws-session-duration               AWS session duration in seconds (defaults to the value provided by the IDP, if set)                [number]
      --aws-region                         AWS region to send requests to                                                                   [required]
      --cache-dir                          Where to store cached data                                           [default: "/home/kczulko/.cache/gsts"]
      --clean                              Start authorization from a clean session state                                                    [boolean]
      --force                              Force re-authorization even with valid session                                   [boolean] [default: false]
      --idp-id                             Identity Provider ID (IdP ID)                                                                    [required]
      --no-credentials-cache               Disable default behaviour of storing credentials in --cache-dir                                   [boolean]
  -o, --output                             Output format                                                                     [choices: "json", "none"]
      --playwright-engine                  Set playwright browser engine              [choices: "chromium", "firefox", "webkit"] [default: "chromium"]
      --playwright-engine-executable-path  Set playwright executable path for browser engine
      --playwright-engine-channel          Set playwright browser engine channel       [choices: "chrome", "chrome-beta", "msedge-beta", "msedge-dev"]
      --sp-id                              Service Provider ID (SP ID)                                                             [string] [required]
      --username                           Username to auto pre-fill during login
  -v, --verbose                            Log verbose output
```
