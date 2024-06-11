From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-lib test `pkgs/top-level/release-attrpaths-superset.nix` infinite recurses on eval-system=aarch64-darwin
Date: Tue, 11 Jun 2024 21:52:36 +0000
Message-ID: <319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319147
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We found (because it broke our build in Lix) that the following nixpkgs lib test is broken. It is run through some derivation in the test suite somewhere; finding that is an exercise to the reader, but it is included underneath `lib/tests/release.nix` somewhere.

Run the following on any platform; it has been observed with this command on aarch64-darwin and x86_64-linux:

```
nix-instantiate --eval --system aarch64-darwin --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names
```

Then you will get an infinite output deepening like the following:

```
trace: warning: tryEval failed at: freshBootstrapTools.test-pkgs.__splicedPackages.__splicedPackages.__splicedPackages.__splicedPackages.AAAAAASomeThingsFailToEvaluate
trace: warning: tryEval failed at: freshBootstrapTools.test-pkgs.__splicedPackages.__splicedPackages.__splicedPackages.__splicedPackages.__splicedPackages.AAAAAASomeThingsFailToEvaluate
```

Eventually it will segfault or otherwise exceed the recursion limit.

We checked that this reproduces on Lix `main`, Nix 2.18, and Nix 2.22, so it is not a Nix implementation bug for any reasonable value of "nix implementation".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the above command from a checkout of nixpkgs.
2. ???
3. Stack overflow!

We don't think this is a regression from https://github.com/NixOS/nixpkgs/pull/317772, but instead, that broken stuff was exposed as broken by actually running it on other platforms than x86_64-linux.

### Expected behavior

Evaluate as normal as is the case for other values of `system`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

Not really a maintainers list as I don't see one, but people who touched the file or the infra recently:

@infinisil 
@RossComputerGuy 
@Gabriella439 
@Ericson2314 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Note that this is *not* a Lix bug.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240611-8a3d063`
 - channels(jade): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319147
