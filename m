From: "starlightsys" <starlightsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jotta-cli
Date: Sat, 08 Mar 2025 12:03:49 +0000
Message-ID: <388188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388188
X-GitHub-Login: starlightsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

1. Add this line to your config:
  ```nix
  services.jotta-cli.enable = true;
  ```
2. Rebuild your config

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trying https://repo.jotta.us/archives/linux/amd64/jotta-cli-0.15.107955_linux_amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

### Additional context

I tried adding an overlay to use a different package since the file for version 0.15.107955 [has been removed](https://repo.jotta.us/archives/linux/amd64/), both with version 0.15.110283 (the lowest available version above 0.15.107955) and with version 0.16.129390 (the highest available version), and in both cases I get this type of error:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l17slqjxha1ha4d1ci3vf31ffjwaxs6m-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283
shrinking /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283/bin/jotta-cli
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283/bin/jottad
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283
stripping (with command strip and flags -S -p) in  /nix/store/dgd7j7ws925q3anaspvr98x7r8f150j3-jotta-cli-0.15.110283/bin
patchelf: cannot find section '.interp'. The input file is most likely statically linked
```

Here is the overlay used (which is a copy of [the package definition](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/jo/jotta-cli/package.nix#L13) just with the version and hash updated):
```nix
{
  lib,
  stdenv,
  fetchzip,
  nixosTests,
}:

let
  arch = "amd64";
in
stdenv.mkDerivation rec {
  pname = "jotta-cli";
  version = "0.15.110283";
  src = fetchzip {
    url = "https://repo.jotta.us/archives/linux/${arch}/jotta-cli-${version}_linux_${arch}.tar.gz";
    sha256 = "sha256-f1kV0bIkp5C/NtxNibvfAYnqCOefZvXakWwj1YymtmI=";
    stripRoot = false;
  };

  installPhase = ''
    install -D usr/bin/jotta-cli usr/bin/jottad -t $out/bin/
    mkdir -p $out/share/bash-completion/completions
  '';

  postFixup = ''
    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jotta-cli
    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/jottad
    $out/bin/jotta-cli completion bash > $out/share/bash-completion/completions/jotta-cli.bash
  '';

  passthru.tests = { inherit (nixosTests) jotta-cli; };

  meta = with lib; {
    description = "Jottacloud CLI";
    homepage = "https://www.jottacloud.com/";
    downloadPage = "https://repo.jotta.us/archives/linux/";
    maintainers = with maintainers; [ evenbrenden ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
  };
}
```

When writing this issue I tried searching Hydra but only got this error message:
```
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%jotta-cli%', 2='10'] at /nix/store/ck1fn1nmdn2565fcwii0r0f6phv9h9hg-hydra-0.1.20250216.c3b6e7b/libexec/hydra/lib/Hydra/Controller/Root.pm line 518
```
Therefore I chose to mark the issue as "No, Hydra cannot reproduce this build failure".

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250305.48913d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/myf9yi8lam7z19q8dydwzk8vyjxs360j-source`

### Notify maintainers

@evenbrenden 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388188
