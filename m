From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: symlinkJoin: regression - no longer works with lib.sources.sourceFilesBySuffices
Date: Mon, 14 Apr 2025 01:01:00 +0000
Message-ID: <398476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398476
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Full MRE: https://github.com/rszyma/nix-symlinkjoin-regression-mre - just clone and use `nix build`.

After https://github.com/NixOS/nixpkgs/pull/345127, in the below code, `s` no longer can be used as path or interpolated into a string, where previously it worked well. Now it fails with an error.
```nix
s = pkgs.symlinkJoin {
    name = "test123";
    paths = pkgs.lib.sources.sourceFilesBySuffices ./. [ ".txt" ];
};
# try to convert into string
"${s}" # <- this will error
```
```
     [...]
     … while evaluating attribute 'paths' of derivation 's'
         at /nix/store/y94iql72nsgsk20cqjws2jbd9ikn1wz0-source/pkgs/build-support/trivial-builders/default.nix:622:11:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          623|           passAsFile = [ "paths" ];

       … from call site
         at /nix/store/y94iql72nsgsk20cqjws2jbd9ikn1wz0-source/pkgs/build-support/trivial-builders/default.nix:622:19:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                   ^
          623|           passAsFile = [ "paths" ];

       … while calling 'mapPaths'
         at /nix/store/y94iql72nsgsk20cqjws2jbd9ikn1wz0-source/pkgs/build-support/trivial-builders/default.nix:602:12:
          601|       mapPaths =
          602|         f: paths:
             |            ^
          603|         map (

       … while calling the 'map' builtin
         at /nix/store/y94iql72nsgsk20cqjws2jbd9ikn1wz0-source/pkgs/build-support/trivial-builders/default.nix:603:9:
          602|         f: paths:
          603|         map (
             |         ^
          604|           path:

       … while evaluating the second argument passed to builtins.map

       error: expected a list but found a set: { _isLibCleanSourceWith = true; filter = «thunk»; name = «thunk»; origSrc = «thunk»; outPath = «thunk»; }
```
cc: @CertainLach, @philiptaron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398476
