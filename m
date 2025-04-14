From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Mon, 14 Apr 2025 19:38:28 +0000
Message-ID: <398130.r2765448610@nixpkgs.nixlore.dev>
In-Reply-To: <398130@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#pullrequestreview-2765448610
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to have adding this script !

---

I let minor suggestions

---

I tested the script on `master`

When i run `nix-update vscode-runner`, it only updates the `package.nix`

I removed the changes

When i run `nix-update vscode-runner --use-update-script`, it fails
```
$ nix eval --json --impure --expr 
let
  
  pkgs = import "/home/pinage404/Project/nixpkgs";
  args =  builtins.functionArgs pkgs;
  inputs = (if args ? system then { system = builtins.currentSystem; } else {}) //
           (if args ? overlays then { overlays = [ ]; } else {});
  pkg = (pkgs inputs)."vscode-runner";
  sanitizePosition = x: x;

  positionFromMeta = pkg: let
    parts = builtins.match "(.*):([0-9]+)" pkg.meta.position;
  in {
    file = builtins.elemAt parts 0;
    line = builtins.fromJSON (builtins.elemAt parts 1);
  };

  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);

  position = if pkg ? isRubyGem then
    raw_version_position
  else if pkg ? isPhpExtension then
    raw_version_position
  else if (builtins.unsafeGetAttrPos "src" pkg) != null then
    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg)
  else
    sanitizePosition (positionFromMeta pkg);
in {
  name = pkg.name;
  old_version = pkg.version or (builtins.parseDrvName pkg.name).version;
  inherit raw_version_position;
  filename = position.file;
  line = position.line;
  urls = pkg.src.urls or null;
  url = pkg.src.url or null;
  rev = pkg.src.rev or null;
  hash = pkg.src.outputHash or null;
  go_modules = pkg.goModules.outputHash or null;
  go_modules_old = pkg.go-modules.outputHash or null;
  cargo_deps = pkg.cargoDeps.outputHash or null;
  cargo_vendor_deps = pkg.cargoDeps.vendorStaging.outputHash or null;
  raw_cargo_lock =
    if pkg ? cargoDeps.lockFile then
      let
        inherit (pkg.cargoDeps) lockFile;
        res = builtins.tryEval (sanitizePosition {
          file = toString lockFile;
        });
      in
      if res.success then res.value.file else false
    else
      null;
  composer_deps = pkg.composerVendor.outputHash or null;
  composer_deps_old = pkg.composerRepository.outputHash or null;
  npm_deps = pkg.npmDeps.outputHash or null;
  pnpm_deps = pkg.pnpmDeps.outputHash or null;
  yarn_deps = pkg.offlineCache.outputHash or null;
  maven_deps = pkg.fetchedMavenDeps.outputHash or null;
  mix_deps = pkg.mixFodDeps.outputHash or null;
  tests = builtins.attrNames (pkg.passthru.tests or {});
  has_update_script = pkg.passthru.updateScript or null != null;
  src_homepage = pkg.src.meta.homepage or null;
  changelog = pkg.meta.changelog or null;
  maintainers = pkg.meta.maintainers or null;
} --extra-experimental-features flakes nix-command
$ nix-shell /home/pinage404/Project/nixpkgs/maintainers/scripts/update.nix --argstr package vscode-runner

Going to be running update for following packages:
 - vscode-runner-1.6.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - vscode-runner-1.6.1: UPDATING ...
 - vscode-runner-1.6.1: ERROR

--- SHOWING ERROR LOG FOR vscode-runner-1.6.1 ----------------------

env: ‘/home/pinage404/Project/nixpkgs/pkgs/by-name/vs/vscode-runner/update.sh’: Permission denied


--- SHOWING ERROR LOG FOR vscode-runner-1.6.1 ----------------------
The update script for vscode-runner-1.6.1 failed with exit code 126
Traceback (most recent call last):
  File "/nix/store/3xakzxcxxlpvcycbad41r6n4xqcmixbl-nix-update-1.7.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/3xakzxcxxlpvcycbad41r6n4xqcmixbl-nix-update-1.7.0/lib/python3.12/site-packages/nix_update/__init__.py", line 311, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/3xakzxcxxlpvcycbad41r6n4xqcmixbl-nix-update-1.7.0/lib/python3.12/site-packages/nix_update/update.py", line 443, in update
    run(
  File "/nix/store/3xakzxcxxlpvcycbad41r6n4xqcmixbl-nix-update-1.7.0/lib/python3.12/site-packages/nix_update/utils.py", line 37, in run
    return subprocess.run(
           ^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-shell', '/home/pinage404/Project/nixpkgs/maintainers/scripts/update.nix', '--argstr', 'package', 'vscode-runner']' returned non-zero exit status 1.
```
How did you test? What did i do wrong?
