From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.0 -> 1.8.1
Date: Sun, 31 Dec 2023 16:52:00 +0000
Message-ID: <277718.rc1438908314@nixpkgs.nixlore.dev>
In-Reply-To: <277718.rc1438904020@nixpkgs.nixlore.dev>
References: <277718@nixpkgs.nixlore.dev> <277718.rc1438904020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277718#discussion_r1438908314
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libtraceevent/default.nix b/pkgs/os-specific/linux/libtraceevent/default.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    checkInputs = [ cunit ];
>  
> +  passthru.updateScript = gitUpdater {
> +    # No nicer place to find latest release.
> +    url = "https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git";
> +    rev-prefix = "libtraceevent-";
> +  };

> `nix-update` can update the package even without the script.

Not for me. I usually try `nix-update P` and `nix-shell maintainers/scripts/update.nix  --argstr package P`.

Both fail for `libtraceevent`:
```
$ nix-update libtraceevent
$ nix eval --json --impure --expr
let

  pkgs = import "/home/slyfox/dev/git/nixpkgs-staging-next";
  args =  builtins.functionArgs pkgs;
  inputs = (if args ? system then { system = builtins.currentSystem; } else {}) //
           (if args ? overlays then { overlays = [ ]; } else {});
  pkg = (pkgs inputs)."libtraceevent";
  sanitizePosition = x: x;

  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);

  position = if pkg ? isRubyGem then
    raw_version_position
  else if pkg ? isPhpExtension then
    raw_version_position
   else
    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg);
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
  npm_deps = pkg.npmDeps.outputHash or null;
  yarn_deps = pkg.offlineCache.outputHash or null;
  tests = builtins.attrNames (pkg.passthru.tests or {});
  has_update_script = pkg.passthru.updateScript or null != null;
  src_homepage = pkg.src.meta.homepage or null;
  changelog = pkg.meta.changelog or null;
} --extra-experimental-features flakes nix-command
warning: unknown experimental feature 'configurable-impure-env'
Traceback (most recent call last):
  File "/nix/store/r15pz72vbp19f8nd8wk18la3ws29fnxl-nix-update-1.0.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/r15pz72vbp19f8nd8wk18la3ws29fnxl-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/r15pz72vbp19f8nd8wk18la3ws29fnxl-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 344, in update
    update_hash = update_version(
                  ^^^^^^^^^^^^^^^
  File "/nix/store/r15pz72vbp19f8nd8wk18la3ws29fnxl-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 285, in update_version
    new_version = fetch_latest_version(
                  ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r15pz72vbp19f8nd8wk18la3ws29fnxl-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/version/__init__.py", line 132, in fetch_latest_version
    raise VersionError(
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/notabug/pypi/savannah/sourcehut/rubygems projects right now
```
```
$ nix-shell maintainers/scripts/update.nix --argstr package libtraceevent
error:
       … while calling the 'derivationStrict' builtin

         at /derivation-internal.nix:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-staging-next/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/slyfox/dev/git/nixpkgs-staging-next/maintainers/scripts/update.nix:223:3:

          222|   '';
          223|   shellHook = ''
             |   ^
          224|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package with an attribute name `libtraceevent` does not have a `passthru.updateScript` attribute defined.
```
After the change `nix-shell maintainers/scripts/update.nix --argstr package libtraceevent` works fine for me. Does `nix-update` work for you as is?
