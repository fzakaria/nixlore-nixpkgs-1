From: "ibrokemypie" <ibrokemypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.rush: fails to launch
Date: Thu, 13 Mar 2025 04:07:30 +0000
Message-ID: <389427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389427
X-GitHub-Login: ibrokemypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Rush no longer functions, running the rush command results in:
```
> rush
node:internal/modules/cjs/loader:1143
  throw err;
  ^

Error: Cannot find module '@pnpm/dependency-path-lockfile-pre-v9'
Require stack:
- /nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js
- /nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/lib/logic/NodeJsCompatibility.js
- /nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/lib/start.js
- /nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/bin/rush
    at Module._resolveFilename (node:internal/modules/cjs/loader:1140:15)
    at Module._load (node:internal/modules/cjs/loader:981:27)
    at Module.require (node:internal/modules/cjs/loader:1231:19)
    at require (node:internal/modules/helpers:177:18)
    at 790969 (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js:32:18)
    at __webpack_require__ (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js:661:41)
    at 522544 (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/commons.js:22618:95)
    at __webpack_require__ (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js:661:41)
    at 715451 (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/commons.js:14950:82)
    at __webpack_require__ (/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js:661:41) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/dist/rush-lib.js',
    '/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/node_modules/@microsoft/rush-lib/lib/logic/NodeJsCompatibility.js',
    '/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/lib/start.js',
    '/nix/store/yy7i0psw91ny4pykn5a5skl1fqa1dp0g-rush-5.149.1/lib/node_modules/@microsoft/rush/bin/rush'
  ]
}

Node.js v18.20.7
```
Using nixpkgs revision e99dc4128d23c6cfe8d86e8dc4ea1f6edfbcff0a instead works as expected.

### Steps to reproduce

Using revision e3e32b642a31e6714ec1b712de8c91a3352ce7e1 of nixpkgs, install nodePackages.rush and run the rush command.

### Expected behaviour

Not an error.

### Screenshots

_No response_

### Relevant log output
```console
The output using a working nixpkgs revision:


> rush
Found configuration in /home/noodle/git/livepreso/livepreso/rush.json


Rush Multi-Project Build Tool 5.141.1 - https://rushjs.io
Node.js version is 18.20.6 (LTS)


usage: rush [-h] [-d] [-q] <command> ...

Rush makes life easier for JavaScript developers who develop, build, and 
publish many packages from a central Git repo. It is designed to handle very 
large repositories supporting many projects and people. Rush provides 
policies, protections, and customizations that help coordinate teams and 
safely onboard new contributors. Rush also generates change logs and 
automates package publishing. It can manage decoupled subsets of projects 
with different release and versioning strategies. A full API is included to 
facilitate integration with other automation tools. If you are looking for a 
proven turnkey solution for monorepo management, Rush is for you.

Positional arguments:
  <command>
    add                 Adds one or more dependencies to the package.json and 
                        runs rush update.
    change              Records changes made to projects, indicating how the 
                        package version number should be bumped for the next 
                        publish.
    check               Checks each project's package.json files and ensures 
                        that all dependencies are of the same version 
                        throughout the repository.
    deploy              Prepares a deployment by copying a subset of Rush 
                        projects and their dependencies to a target folder
    init                Initializes a new repository to be managed by Rush
    init-autoinstaller  Initializes a new autoinstaller
    init-deploy         Creates a deployment scenario config file for use 
                        with "rush deploy".
    init-subspace       Create a new subspace.
    install             Install package dependencies for all projects in the 
                        repo according to the shrinkwrap file
    link                Create node_modules symlinks for all projects
    list                List package information for all projects in the repo
    publish             Reads and processes package publishing change 
                        requests generated by "rush change".
    purge               For diagnostic purposes, use this command to delete 
                        caches and other temporary files used by Rush
    remove              Removes one or more dependencies from the package.
                        json and runs rush update.
    scan                When migrating projects into a Rush repo, this 
                        command is helpful for detecting undeclared 
                        dependencies.
    setup               (EXPERIMENTAL) Invoke this command before working in 
                        a new repo to ensure that any required prerequisites 
                        are installed and permissions are configured.
    unlink              Delete node_modules symlinks for all projects in the 
                        repo
    update              Install package dependencies for all projects in the 
                        repo, and create or update the shrinkwrap file as 
                        needed
    install-autoinstaller
                        Install autoinstaller package dependencies
    update-autoinstaller
                        Updates autoinstaller package dependencies
    update-cloud-credentials
                        (EXPERIMENTAL) Update the credentials used by the 
                        build cache provider.
    upgrade-interactive
                        Provides interactive prompt for upgrading package 
                        dependencies per project
    version             Manage package versions in the repo.
    alert               (EXPERIMENTAL) View and manage Rush alerts for the 
                        repository
    build               Build all projects that haven't been built, or have 
                        changed since they were last built.
    build:docker        Builds a multi-arch docker image of the UI.
    build:dependencies  Builds a single-arch docker image of the UI 
                        dependencies.
    build:cypress       Builds the Cypress binary and copies it to your local 
                        machine. This command will take a while.
    precommit           Used by the pre-commit Git hook. This command invokes 
                        lint-staged to lint staged changes.
    prettier            Format codebase when prettier version changes
    check-changes       update changes file
    coverage            update changes file
    test                Run tests
    deploy-prod         Deploy the thing
    rebuild             Clean and rebuild the entire set of projects.
    tab-complete        Provides tab completion.

Optional arguments:
  -h, --help            Show this help message and exit.
  -d, --debug           Show the full call stack if an error occurs while 
                        executing the tool
  -q, --quiet           Hide rush startup information

For detailed help about a specific command, use: rush <command> -h
```
### Additional context

_No response_

### System metadata
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.81, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/noodle/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/noodle/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/noodle/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/noodle/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389427
