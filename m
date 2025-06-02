From: "starsep" <starsep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freetube: not launching, freetubesettings.db permission denied
Date: Mon, 02 Jun 2025 10:44:41 +0000
Message-ID: <413198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413198
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

FreeTube app is not starting. It hangs.
Based on logs I suspect issue is with read-only settings database.
I tried both stable and unstable nixpkgs.

Flatpak-installed FreeTube works on the same device.

### Steps to reproduce

1. `nix-shell -p freetube`
2. `freetube`


### Expected behaviour

FreeTube launches :)

### Screenshots

_No response_

### Relevant log output

```console
(node:272505) UnhandledPromiseRejectionWarning: Error: EACCES: permission denied, open '/nix/store/hiyglbjn98nc5cjzyxagbfhy9hld90in-hm_freetubesettings.db'
    at async Object.open (node:internal/fs/promises:638:25)
    at async y (/nix/store/3i7gm8w6xd2cxcvh64gvlhhynrwrpf5g-freetube-0.23.5/share/freetube/resources/app.asar/dist/main.js:2:40844)
    at async e.exports.crashSafeWriteFileLinesAsync (/nix/store/3i7gm8w6xd2cxcvh64gvlhhynrwrpf5g-freetube-0.23.5/share/freetube/resources/app.asar/dist/main.js:2:41656)
    at async l.persistCachedDatabaseAsync (/nix/store/3i7gm8w6xd2cxcvh64gvlhhynrwrpf5g-freetube-0.23.5/share/freetube/resources/app.asar/dist/main.js:2:36582)
    at async l.loadDatabaseAsync (/nix/store/3i7gm8w6xd2cxcvh64gvlhhynrwrpf5g-freetube-0.23.5/share/freetube/resources/app.asar/dist/main.js:2:39870)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:272505) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802985.a59eb7800787`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/im2ksnmi4gf7s145gngmgxwsymfl322w-nixos-25.05/nixos`

### Notify maintainers

@ryneeverett @pentane @ryand56 @sigmasquadron @ddogfoodd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413198
