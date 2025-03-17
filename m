From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ironicclient: test failures currently breaking openstackclient installation on unstable
Date: Mon, 17 Mar 2025 18:35:17 +0000
Message-ID: <390730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390730
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The installation of the openstackclient-full package which pulls in the ironic package as a dependency is currently breaking due to the following test failures:

```
error: builder for '/nix/store/l5667f3j5scsigv6cpxvhcxxg731kdyg-python3.12-python-ironicclient-5.10.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       >
       >
       > ======
       > Totals
       > ======
       > Ran: 1121 tests in 1.1890 sec.
       >  - Passed: 1083
       >  - Skipped: 0
       >  - Expected Fail: 0
       >  - Unexpected Success: 0
       >  - Failed: 38
       > Sum of execute time for each test: 3.5572 sec.
       >
       > ==============
       > Worker Balance
       > ==============
       >  - Worker 0 (141 tests) => 0:00:00.850455
       >  - Worker 1 (140 tests) => 0:00:00.432133
       >  - Worker 2 (140 tests) => 0:00:00.395382
       >  - Worker 3 (140 tests) => 0:00:00.419029
       >  - Worker 4 (140 tests) => 0:00:00.440506
       >  - Worker 5 (140 tests) => 0:00:00.476033
       >  - Worker 6 (140 tests) => 0:00:00.482362
       >  - Worker 7 (140 tests) => 0:00:00.404758
       For full logs, run 'nix log /nix/store/l5667f3j5scsigv6cpxvhcxxg731kdyg-python3.12-python-ironicclient-5.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/47x3bf6rahm1rfbb1m6rp5g91k8378a8-python3.12-python-openstackclient-7.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3q5y88652kh2008xbaljy9dkdj2ijg6r-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m9i4m796b13w6gs2hqld0pj0s897qlji-nixos-system-richese-25.05.20250315.c80f6a7.drv' failed to build
```

The full failure log can be found [here](https://gist.github.com/nipsy/baf64575d9b4650e88ead65eb7a916d6).

### Steps to reproduce

1. Select openstackclient-full for installation on unstable.
2. Rebuild fails with the above.

### Expected behaviour

It shouldn't break the rebuild.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`

### Notify maintainers

@SuperSandro2000 @anthonyroussel @Vinetos 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390730
