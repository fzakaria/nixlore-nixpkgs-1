From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: daggerfall-unity: Desktop file is broken
Date: Sun, 26 Jan 2025 03:45:48 +0000
Message-ID: <376877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376877
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The application doesn't have an icon and fails to launch from an application list that uses the `daggerfall-unity.desktop` provided in the package. Namely, rofi drun.

It happens because the `daggerfall-unity.desktop`'s Exec path is pointing at an execution file that isn't in the same directory as .desktop file. 
Path should have the correct path, maybe `../../DaggerfallUnity.x86_64`. But didn't check

Icon is missing for the same reason, icon is contained in `/DaggerfallUnity_Data/Resources/UnityPlayer.png`

### Steps to reproduce

1. rofi show -drun
2. search `Daggerfall`
3. choose it

### Expected behaviour

Game should launch normally and should have an icon in application list

### Screenshots

![Image](https://github.com/user-attachments/assets/87205a2f-43c1-472d-8b34-c7e7f2b52eb5)

### Relevant log output

```console

```

### Additional context

`nix run nixpkgs#daggerfall-unity` Also doesn't work. Might need to change the location of binary file before editing the `.desktop` file
```sh
error: unable to execute '/nix/store/fd0216wq004qanp4zk7c3sj4s3678842-daggerfall-unity-1.1.1/bin/DaggerfallUnity.x86_64': No such file or directory
```
I can launch it if I follow the hash path and execute `DaggerfallUnity.x86_64` myself

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 25.05 (Warbler), 25.05.20250124.825479c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/kmns8raz2za5ra55bnbj7srxrya3bild-source`
```

### Notify maintainers

@l0b0 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376877
