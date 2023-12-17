From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop (aarch64) : 6.40.0 -> 6.42.0
Date: Sun, 17 Dec 2023 15:41:41 +0000
Message-ID: <274986.c1859205610@nixpkgs.nixlore.dev>
In-Reply-To: <274986@nixpkgs.nixlore.dev>
References: <274986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274986#issuecomment-1859205610
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the update script for updating the hash of aarch64 fails because I do not have aarch64 system. However I don't think an aarch64 system is required to update only the hashes.

Log -
```
+++ dirname ./update.sh
++ cd .
++ pwd
+ SCRIPT_DIR=/home/prometheus/Nixpkgs/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop
+ case "$UPDATE_NIX_ATTR_PATH" in
++ curl_github https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest
++ curl https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest
++ jq -r .tag_name
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2551  100  2551    0     0   6633      0 --:--:-- --:--:-- --:--:--  6625
+ latestTag=v6.42.0
++ expr v6.42.0 : 'v\(.*\)'
+ latestVersion=6.42.0
++ curl_github https://api.github.com/repos/0mniteck/Signal-Desktop-Mobian/releases/latest
++ curl https://api.github.com/repos/0mniteck/Signal-Desktop-Mobian/releases/latest
++ jq -r .tag_name
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2361  100  2361    0     0   5241      0 --:--:-- --:--:-- --:--:--  5246
+ latestVersionAarch64=6.42.0
+ echo 'Updating signal-desktop for x86_64-linux'
Updating signal-desktop for x86_64-linux
+ nix-update --version 6.42.0 --system x86_64-linux --override-filename /home/prometheus/Nixpkgs/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop.nix signal-desktop
$ nix eval --json --impure --expr 
let
  
  pkgs = import "/home/prometheus/Nixpkgs/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop";
  args =  builtins.functionArgs pkgs;
  inputs = (if args ? system then { system = "x86_64-linux"; } else {}) //
           (if args ? overlays then { overlays = [ ]; } else {});
  pkg = (pkgs inputs)."signal-desktop";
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
} --system x86_64-linux --extra-experimental-features flakes nix-command
error:
       … while evaluating attribute 'cargo_deps'

         at «string»:31:3:

           30|   go_modules_old = pkg.go-modules.outputHash or null;
           31|   cargo_deps = pkg.cargoDeps.outputHash or null;
             |   ^
           32|   raw_cargo_lock =

       … from call site

         at «string»:8:10:

            7|            (if args ? overlays then { overlays = [ ]; } else {});
            8|   pkg = (pkgs inputs)."signal-desktop";
             |          ^
            9|   sanitizePosition = x: x;

       error: function 'anonymous lambda' called without required argument 'hostPlatform'

       at /home/prometheus/Nixpkgs/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix:1:1:

            1| { hostPlatform, callPackage }: {
             | ^
            2|   signal-desktop = if hostPlatform.system == "aarch64-linux"
Traceback (most recent call last):
  File "/nix/store/4fnjv4zmyhl3vid5kn72ab9rw8h7v6p6-nix-update-1.0.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/4fnjv4zmyhl3vid5kn72ab9rw8h7v6p6-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/4fnjv4zmyhl3vid5kn72ab9rw8h7v6p6-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 322, in update
    package = eval_attr(opts)
              ^^^^^^^^^^^^^^^
  File "/nix/store/4fnjv4zmyhl3vid5kn72ab9rw8h7v6p6-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/eval.py", line 181, in eval_attr
    res = run(cmd)
          ^^^^^^^^
  File "/nix/store/4fnjv4zmyhl3vid5kn72ab9rw8h7v6p6-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/utils.py", line 37, in run
    return subprocess.run(
           ^^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', 'eval', '--json', '--impure', '--expr', '\nlet\n  \n  pkgs = import "/home/prometheus/Nixpkgs/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop";\n  args =  builtins.functionArgs pkgs;\n  inputs = (if args ? system then { system = "x86_64-linux"; } else {}) //\n           (if args ? overlays then { overlays = [ ]; } else {});\n  pkg = (pkgs inputs)."signal-desktop";\n  sanitizePosition = x: x;\n\n  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);\n\n  position = if pkg ? isRubyGem then\n    raw_version_position\n  else if pkg ? isPhpExtension then\n    raw_version_position\n   else\n    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg);\nin {\n  name = pkg.name;\n  old_version = pkg.version or (builtins.parseDrvName pkg.name).version;\n  inherit raw_version_position;\n  filename = position.file;\n  line = position.line;\n  urls = pkg.src.urls or null;\n  url = pkg.src.url or null;\n  rev = pkg.src.rev or null;\n  hash = pkg.src.outputHash or null;\n  go_modules = pkg.goModules.outputHash or null;\n  go_modules_old = pkg.go-modules.outputHash or null;\n  cargo_deps = pkg.cargoDeps.outputHash or null;\n  raw_cargo_lock =\n    if pkg ? cargoDeps.lockFile then\n      let\n        inherit (pkg.cargoDeps) lockFile;\n        res = builtins.tryEval (sanitizePosition {\n          file = toString lockFile;\n        });\n      in\n      if res.success then res.value.file else false\n    else\n      null;\n  npm_deps = pkg.npmDeps.outputHash or null;\n  yarn_deps = pkg.offlineCache.outputHash or null;\n  tests = builtins.attrNames (pkg.passthru.tests or {});\n  has_update_script = pkg.passthru.updateScript or null != null;\n  src_homepage = pkg.src.meta.homepage or null;\n  changelog = pkg.meta.changelog or null;\n}', '--system', 'x86_64-linux', '--extra-experimental-features', 'flakes nix-command']' returned non-zero exit status 1.
```
