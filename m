From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Fri, 13 Jun 2025 02:22:15 +0000
Message-ID: <416072.c2968785027@nixpkgs.nixlore.dev>
In-Reply-To: <416072@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#issuecomment-2968785027
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updater doesn't seem to work for me and package supported platforms looks like it got messed up.
```bash
 NIXPKGS_ALLOW_UNFREE=1 nix build .#_1password-gui --impure
error: Package ‘1password-8.10.78’ in /nix/store/3hs2pc9s2v5qv7a5mnrhsyah26q34h4j-source/pkgs/by-name/_1/_1password-gui/package.nix:29 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "darwin"
           "linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
EDIT: looks like i can invoke it from `nix-shell maintainers/scripts/update.nix --argstr package _1password-gui --argstr commit true --argstr skip-prompt true` but not the normal way i always do updates with `nix-update --commit -u $1`.. weird.
```bash
error:
       … while evaluating attribute 'hash'
         at «string»:38:3:
           37|   tag = pkg.src.tag or null;
           38|   hash = pkg.src.outputHash or null;
             |   ^
           39|   go_modules = pkg.goModules.outputHash or null;

       … while evaluating the attribute 'src.outputHash'
         at /home/khaneliman/Documents/github/nixpkgs/pkgs/by-name/_1/_1password-gui/linux.nix:55:5:
           54|     version
           55|     src
             |     ^
           56|     meta

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: unsupported architecture x86-64
Traceback (most recent call last):
  File "/nix/store/azzg55hz8qfz9vrp530awg8gyjdbcx15-nix-update-1.11.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/azzg55hz8qfz9vrp530awg8gyjdbcx15-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/__init__.py", line 347, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/azzg55hz8qfz9vrp530awg8gyjdbcx15-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/update.py", line 515, in update
    package = eval_attr(opts)
              ^^^^^^^^^^^^^^^
  File "/nix/store/azzg55hz8qfz9vrp530awg8gyjdbcx15-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/eval.py", line 223, in eval_attr
    res = run(cmd)
          ^^^^^^^^
  File "/nix/store/azzg55hz8qfz9vrp530awg8gyjdbcx15-nix-update-1.11.0/lib/python3.12/site-packages/nix_update/utils.py", line 40, in run
    return subprocess.run(
           ^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', 'eval', '--json', '--impure', '--expr', '\nlet\n  \n  pkgs = import "/home/khaneliman/Documents/github/nixpkgs";\n  args =  builtins.functionArgs pkgs;\n  inputs = (if args ? system then { system = builtins.currentSystem; } else {}) //\n           (if args ? overlays then { overlays = [ ]; } else {});\n  pkg = (pkgs inputs)."_1password-gui";\n  sanitizePosition = x: x;\n\n  positionFromMeta = pkg: let\n    parts = builtins.match "(.*):([0-9]+)" pkg.meta.position;\n  in {\n    file = builtins.elemAt parts 0;\n    line = builtins.fromJSON (builtins.elemAt parts 1);\n  };\n\n  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);\n\n  position = if pkg ? isRubyGem then\n    raw_version_position\n  else if pkg ? isPhpExtension then\n    raw_version_position\n  else if (builtins.unsafeGetAttrPos "src" pkg) != null then\n    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg)\n  else\n    sanitizePosition (positionFromMeta pkg);\nin {\n  name = pkg.name;\n  old_version = pkg.version or (builtins.parseDrvName pkg.name).version;\n  inherit raw_version_position;\n  filename = position.file;\n  line = position.line;\n  urls = pkg.src.urls or null;\n  url = pkg.src.url or null;\n  rev = pkg.src.rev or null;\n  tag = pkg.src.tag or null;\n  hash = pkg.src.outputHash or null;\n  go_modules = pkg.goModules.outputHash or null;\n  go_modules_old = pkg.go-modules.outputHash or null;\n  cargo_deps = pkg.cargoDeps.outputHash or null;\n  cargo_vendor_deps = pkg.cargoDeps.vendorStaging.outputHash or null;\n  raw_cargo_lock =\n    if pkg ? cargoDeps.lockFile then\n      let\n        inherit (pkg.cargoDeps) lockFile;\n        res = builtins.tryEval (sanitizePosition {\n          file = toString lockFile;\n        });\n      in\n      if res.success then res.value.file else false\n    else\n      null;\n  composer_deps = pkg.composerVendor.outputHash or null;\n  composer_deps_old = pkg.composerRepository.outputHash or null;\n  npm_deps = pkg.npmDeps.outputHash or null;\n  pnpm_deps = pkg.pnpmDeps.outputHash or null;\n  yarn_deps = pkg.yarnOfflineCache.outputHash or null;\n  yarn_deps_old = pkg.offlineCache.outputHash or null;\n  maven_deps = pkg.fetchedMavenDeps.outputHash or null;\n  has_nuget_deps = pkg ? nugetDeps;\n  mix_deps = pkg.mixFodDeps.outputHash or null;\n  tests = builtins.attrNames (pkg.passthru.tests or {});\n  has_update_script = pkg.passthru.updateScript or null != null;\n  src_homepage = pkg.src.meta.homepage or null;\n  changelog = pkg.meta.changelog or null;\n  maintainers = pkg.meta.maintainers or null;\n}', '--extra-experimental-features', 'flakes nix-command']' returned non-zero exit status 1.
```
or
```bash
nix build .#_1password-gui.passthru.updateScript
++ dirname ./result
+ cd -- .
+ REPOLOGY_PROJECT_URI=https://repology.org/api/v1/project/1password
+ APP_UPDATES_URI_BASE=https://app-updates.agilebits.com/check/2/99/aarch64/OPM8/en/0/A1
+ CURL=("curl" "--silent" "--show-error" "--fail" "--proto" "=https" "--tlsv1.2" "-H" "user-agent: nixpkgs#_1password-gui update.sh")
+ JQ=("jq" "--raw-output" "--exit-status")
./result: line 83: UPDATE_NIX_ATTR_PATH: unbound variable
```
