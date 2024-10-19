From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapserver: add a passthru.updateScript and update to 8.2.2
Date: Sat, 19 Oct 2024 06:44:33 +0000
Message-ID: <344208.c2423621811@nixpkgs.nixlore.dev>
In-Reply-To: <344208@nixpkgs.nixlore.dev>
References: <344208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344208#issuecomment-2423621811
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like automatic update just works, see #349552. So why we need updateScript?

I am not sure how to test it.

Mic92/nix-update is failing to update without this PR (but I see https://github.com/NixOS/nixpkgs/pull/349552 working).
```
nix run github:Mic92/nix-update -- mapserver
$ nix eval --json --impure --expr
let

  pkgs = import "/home/imincik/Projects/nix/nixpkgs/code";
  args =  builtins.functionArgs pkgs;
  inputs = (if args ? system then { system = builtins.currentSystem; } else {}) //
           (if args ? overlays then { overlays = [ ]; } else {});
  pkg = (pkgs inputs)."mapserver";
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
fetch https://github.com/MapServer/MapServer/releases.atom
Update 8.2.2 -> rel-8-2-2 in /home/imincik/Projects/nix/nixpkgs/code/pkgs/by-name/ma/mapserver/package.nix
$ nix-build --expr let src = (import "/home/imincik/Projects/nix/nixpkgs/code" (if (builtins.hasAttr "config" (builtins.functionArgs (import "/home/imincik/Projects/nix/nixpkgs/code"))) then { config.checkMeta = false; overlays = []; } else { }))."mapserver".src; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = ""; outputHashAlgo = "sha256"; }) --extra-experimental-features flakes nix-command
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/xg36jixpqnn2nblsfjkbmp92nd7iq0ca-source.drv
building '/nix/store/xg36jixpqnn2nblsfjkbmp92nd7iq0ca-source.drv'...

trying https://github.com/MapServer/MapServer/archive/rel-rel-8-2-2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/xg36jixpqnn2nblsfjkbmp92nd7iq0ca-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/MapServer/MapServer/archive/rel-rel-8-2-2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/xg36jixpqnn2nblsfjkbmp92nd7iq0ca-source.drv'.
Traceback (most recent call last):
  File "/nix/store/l3j7svk2fky72721j8f4pk5svvg3db0y-nix-update-1.0.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/l3j7svk2fky72721j8f4pk5svvg3db0y-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/__init__.py", line 311, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/l3j7svk2fky72721j8f4pk5svvg3db0y-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 461, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/l3j7svk2fky72721j8f4pk5svvg3db0y-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 146, in update_src_hash
    target_hash = nix_prefetch(opts, "src")
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l3j7svk2fky72721j8f4pk5svvg3db0y-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 128, in nix_prefetch
    raise UpdateError(
nix_update.errors.UpdateError: failed to retrieve hash when trying to update mapserver.src
```
