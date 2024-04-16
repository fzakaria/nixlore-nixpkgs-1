From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos tests fails on macOS, even with a remote builder configured
Date: Tue, 16 Apr 2024 16:17:18 +0000
Message-ID: <304580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304580
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running nixos tests fails in on darwin with a "package xyz is not available on the requested hostPlatform" error.

### Steps To Reproduce
Set up a [darwin linux builder](https://nixos.org/manual/nixpkgs/stable/#sec-darwin-builder).

Then run one of the nixos tests in nixpkgs.  For example:

```
nix build -L  nixpkgs#nixosTests.k3s.single-node.k3s_1_29
```

I get the following output:

```
❯ nix build -L --rebuild nixpkgs\#nixosTests.k3s.single-node.k3s_1_26
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/rbkcv82pwkdfksh3qq3v5w0ha1nlzm84-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘k3s-1.26.15+k3s1’ in /nix/store/rbkcv82pwkdfksh3qq3v5w0ha1nlzm84-source/pkgs/applications/networking/cluster/k3s/builder.nix:83 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
...
```
### Expected behavior
The test runs successfully.

### Additional context
I've got a Linux builder set up via nix-darwin, and am able to build Linux packages and run NixOS VMs, as long as I set `virtualisation.host.pkgs` correctly.  And I'm able to run the [example here](https://discourse.nixos.org/t/macos-support-for-running-nixos-tests/40801).  But I cannot successfully run any of the tests in nixpkgs.

### Notify maintainers
@Gabriella439 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/rbkcv82pwkdfksh3qq3v5w0ha1nlzm84-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304580
