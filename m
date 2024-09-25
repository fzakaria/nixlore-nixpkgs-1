From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writeShellApplication's derivationArgs don't allow overwriting allowSubstitutes and preferLocalBuild
Date: Wed, 25 Sep 2024 10:53:31 +0000
Message-ID: <344414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344414
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
writeShellApplication's uses following defaults:

```nix
      allowSubstitutes = true;
      preferLocalBuild = false;
```

it also provides `derivationArgs` for setting custom derivation attributes, however since it's implemented as follows:

```nix
    writeTextFile {
      inherit name meta derivationArgs;
      executable = true;
      destination = "/bin/${name}";
      allowSubstitutes = true;
      preferLocalBuild = false;
      ...
```

one cannot overwrite allowSubstitutes and preferLocalBuild with it (and need to resort to `overrideAttrs` instead

### Steps To Reproduce

build the following and observer that it's always looked up in binary caches first, before attempting a local build

```nix
pkgs.writeShellApplication {
  name = "test";
  text = "echo test";
  derivationArgs = { preferLocalBuild = false; };
}
```

as opposed to the following which build locally

```nix
(pkgs.writeShellApplication {
  name = "test";
  text = "echo test";
}).overrideAttrs { preferLocalBuild = true; }
```

### Expected behavior
First snippet above should build locally.
 
This can be fixed by moving  `allowSubstitutes = true; preferLocalBuild = false;` above the `inherit`. Happy to submit a PR

### Notify maintainers

Not sure who to tag.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.3`
 - channels(root): `"nixos-22.05pre351617.942b0817e89"`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344414
