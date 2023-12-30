From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage Cannot Append to Environment Variables
Date: Sat, 30 Dec 2023 16:43:53 +0000
Message-ID: <277750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277750
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to append to the `PATH` environment variable on a layer I am building with dockerTools, but it doesn't look like it is possible:
```nix
pkgs.dockerTools.buildImage {
      name = "flutter-env";
      fromImage = fromImage;
      config = {
        Env = [
          "FLUTTER_HOME=${FLUTTER_HOME}" # Works
          "PATH=\${PATH}:${FLUTTER_HOME}/bin:${FLUTTER_HOME}/bin/cache/dart-sdk/bin"# Does not work
          ];
      };
};
```
`${PATH}` Does not resolve to the previous path, but instead to literal `${PATH}`. I can't just override `PATH` because I need the path from the previous images. I know this is easily done in a `dockerfile` and `dockerTools` config follows the 1.2 spec https://github.com/moby/moby/blob/daa4618da826fb1de4fc2478d88196edbba49b2f/image/spec/v1.2.md

It should be possible to append to paths like in docker.

### Steps To Reproduce
Use this flake
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    packages.x86_64-linux = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      FLUTTER_HOME="/usr/local/flutter";
      ensurePathExists = pkgs.dockerTools.buildImage {
        name = "ensure-path-exists";
        config = {
          Env = [
            "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin"
          ];
        };
        copyToRoot = pkgs.buildEnv {
          name = "bash";
          pathsToLink = [ "/bin" ];
          paths = with pkgs; [
            bashInteractive
          ];
        };
      };
    in {
      envTest = pkgs.dockerTools.buildImage {
        name = "env-test";
        fromImage = ensurePathExists;
        config = {
          Env = [
            "FLUTTER_HOME=${FLUTTER_HOME}" # Works
            "PATH=/bin:\${PATH}:${FLUTTER_HOME}/bin:${FLUTTER_HOME}/bin/cache/dart-sdk/bin"# Does not work
          ];
        };
      };
    };
  };
}
```
build and Load with docker or podman.
```bash
nix build .#envTest
podman load < ./result
```
Run the below replacing the resulting image name from above
```bash
podman run -it --rm localhost/env-test:95qm3ypxwfakj6w2y63iavcjs1xz783z bash
```
echo path
```bash
echo $PATH
```
The result is
```
/bin:${PATH}:/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin
```
### Expected behavior
Env should replace `PATH` like in a dockerfile. So the path should be
```
/bin:/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin:/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin
```
### Additional context
Also tried:
- `runAsRoot`, but `env` changes are not persisted.
- $${PATH} yields
```
/bin:$${PATH}:/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin
```
- ${"PATH"} yields
```
/bin:PATH:/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin
```
- Not escaping `$` causing the build to fail since it excepts a nix variable named `PATH` to be set

### Notify maintainers
Sorry if I at the wrong person
@roberth @infinisil @nlewo @lucabrunox @risicle

### Metadata
```console
henry@nixos:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.13, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277750
