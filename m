From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Sun, 15 Oct 2023 02:05:15 +0000
Message-ID: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build bruno (I will show my partial derivation right below)
2. See that it fails with ENOTCACHED for js-yaml

### Expected behavior
Build not failing at npm install time

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Code for bruno (would be stored in `pkgs/by-name/br/bruno/package.nix`
```nix
{ lib

, fetchFromGitHub
, buildNpmPackage
, nix-update-script
, electron_25-bin
}:

buildNpmPackage rec {
  pname = "bruno";
  version = "0.20.0";

  src = fetchFromGitHub {
    owner = "usebruno";
    repo = "bruno";
    rev = "master";
    hash = "sha256-jwFzvOQhUDDK/5BK2rKdTB6xuFkvzQnGBTTXIifajUE=";
    # rev = "v${version}";
    # hash = "sha256-NaA7WO/DfETnFEDKRdojcZgSgNrNTbFFIffSxXxbBG4=";
  };

  buildInputs = [
    electron_25-bin
  ];

  npmDepsHash = "sha256-13gHlz+MjPRHiy/fvauSxoHVHJ7pULLAL9/r77ZLYWk=";
  # npmDepsHash = "sha256-s/BqHfpZJu1kB8FCXcPTyUCeduaFbt0Tuk959YL4mvA=";
  npmWorkspace = "packages/bruno-electron";
  # npmPackFlags = [ "--ignore-scripts" ];

  # installPhase = ''
  #   runHook preInstall
  #   mkdir -p "$out/bin"
  #   cp -R opt $out
  #   cp -R "usr/share" "$out/share"
  #   ln -s "$out/opt/Bruno/bruno" "$out/bin/bruno"
  #   chmod -R g-w "$out"
  #   runHook postInstall
  # '';

  postFixup = ''
    substituteInPlace "$out/share/applications/bruno.desktop" \
      --replace "/opt/Bruno/bruno" "$out/bin/bruno"
  '';

  passthru.updateScript = nix-update-script { };

  meta = with lib; {
    description = "Open-source IDE For exploring and testing APIs.";
    homepage = "https://www.usebruno.com";
    license = licenses.mit;
    maintainers = with maintainers; [ water-sucks lucasew ];
    platforms = [ "x86_64-linux" ];
  };
}
```
Logs of the derivation:
```
unpacking sources
unpacking source archive /nix/store/ba8cq54na1ayg5f40lgbdvp21q170r9r-source
source root is source
patching sources
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/fzmdc4kw06yrrd2bz124s83idd8hfmx2-bruno-0.20.0-npm-deps/package-lock.json
Installing dependencies
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/js-yaml failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/fzmdc4kw06yrrd2bz124s83idd8hfmx2-bruno-0.20.0-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
Note that `js-yaml` is referenced 6 times in the lockfile.

I tested with a few versions from 0.18 to master. Same issue.

### Notify maintainers
@water-sucks as also a maintainer of bruno
@winterqt from git blame
@sternenseemann from git blame
@lilyinstarlight from git blame

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261137
