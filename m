From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swagger-cli: noBrokenSymlinks
Date: Wed, 19 Mar 2025 13:06:56 +0000
Message-ID: <391281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391281
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

sweagger-cli build is still broken since feb 8. The problem was originally mentioned by myself in #380227 but I had made a common issue for this and bitwarden-cli (thinking the root cause was common), which has been repaired since.


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/p10k5z3rm4az46v4mz3yga1fp39hmi2q-swagger-cli-4.0.4.drv'...
error: builder for '/nix/store/p10k5z3rm4az46v4mz3yga1fp39hmi2q-swagger-cli-4.0.4.drv' failed with exit code 1;
       last 25 log lines:
       > patching script interpreter paths in /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/parser points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/@babel/parser/bin/babel-parser.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/bump points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/@jsdevtools/version-bump-prompt/bin/bump.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/depcheck points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/depcheck/bin/depcheck.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/eslint points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/eslint/bin/eslint.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/acorn points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/acorn/bin/acorn
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/flat points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/flat/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/he points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/he/bin/he
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/json5 points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/json5/lib/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/mkdirp points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/mkdirp/bin/cmd.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/mocha points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/mocha/bin/mocha
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/_mocha points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/mocha/bin/_mocha
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/jsesc points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/jsesc/bin/jsesc
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/npm-check points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/npm-check/bin/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/rimraf points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/rimraf/bin.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/semver points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/semver/bin/semver.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/nyc points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/nyc/bin/nyc.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/rc points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/rc/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/is-ci points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/is-ci/bin.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/shx points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/shx/lib/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/strip-indent points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/strip-indent/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/uuid points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/uuid/bin/uuid
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/node-which points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/which/bin/node-which
       > ERROR: noBrokenSymlinks: the symlink /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/.bin/shjs points to a missing target: /nix/store/222di688knzbvw8f973wbc285rs3z874-swagger-cli-4.0.4/lib/node_modules/@apidevtools/swagger-cli/node_modules/shelljs/bin/shjs
       > ERROR: noBrokenSymlinks: found 23 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/p10k5z3rm4az46v4mz3yga1fp39hmi2q-swagger-cli-4.0.4.drv'.
error: 1 dependencies of derivation '/nix/store/q6nbxbq0c7an0r1rzd5xz9hhdg54m3a1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vsc905ig41ylpmyqmp4w5xsdvfw1nn2q-nixos-system-nixos-25.05.20250313.6607cf7.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250318.b6eaf97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391281
