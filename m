From: "LunarLambda" <LunarLambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: forgejo: Static File Root Path: "@data@" Is REQUIRED but not accessible.
Date: Thu, 28 Mar 2024 17:09:11 +0000
Message-ID: <299802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299802
X-GitHub-Login: LunarLambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

forgejo fails to start up because the static file root path that is meant to point at the `data` output of the package was not correctly patched at build time

### Steps To Reproduce
Steps to reproduce the behavior:
1. install forgejo (I used nixpkgs-unstable)
2. run `/nix/var/nix/profiles/default/bin/gitea doctor check -c /etc/forgejo/app.ini` (I was moving an existing install to the nix package to be up to date)
3. Observe the following output:
```
 - [I] Static File Root Path:      "@data@"
 - [E]     Is REQUIRED but is not accessible. ERROR: stat @data@: no such file or directory
 - [E] Please check your configuration files and try again.
```
### Expected behavior

Forgejo should find the required frontend files provided by the `data` output and start properly.

### Additional context
I am aware that using nix and especially nixpkgs-unstable on a non-NixOS system comes with essentially no warranty whatsoever. However, given that the nix derivation is clearly intended to remove this `@data@` placeholder ([source](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/version-management/forgejo/default.nix#L61-L67)) and that it failing to do so seems to be the only thing wrong with my installation, I do not believe there is an error on my part.

### Notify maintainers
@emilylange @urandom @bendlas @adamcstephens

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299802
