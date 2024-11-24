From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcrun breaks interactive applications
Date: Sun, 24 Nov 2024 19:31:53 +0000
Message-ID: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `xcrun` command present in Nixpkgs behaves differently from Apple's version when it launches interactive applications. This results in some inconveniences when using a Nix devshell. For example, `/usr/bin/git` won't use the pager and also won't color the output.

## Steps To Reproduce

Compare the return value of `isatty()` inside and outside of a Nix devshell:

```bash
❯ /usr/bin/python3 -c 'import os; import sys; print(os.isatty(sys.stdout.fileno()))'
True
❯ nix develop 'github:NixOS/nixpkgs/8edf06bea5bcbee082df1b7369ff973b91618b8d#hello' -c /usr/bin/python3 -c 'import os; import sys; print(os.isatty(sys.stdout.fileno()))'
False
```

## Expected behavior

Both output should be `True`.

## Additional context

This happens because Nixpkgs' xcrun redirects stdout/stderr of the child process to a pipe. Apple's version probably doesn't.

https://github.com/facebookarchive/xcbuild/blob/dbaee552d2f13640773eb1ad3c79c0d2aca7229c/Libraries/xcsdk/Tools/xcrun.cpp#L472
https://github.com/facebookarchive/xcbuild/blob/dbaee552d2f13640773eb1ad3c79c0d2aca7229c/Libraries/process/Sources/DefaultLauncher.cpp#L215-L262

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/Users/midchildan/.nix-defexpr/50-home-manager/nixpkgs`

## Notify maintainers

@NixOS/darwin-core 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358795
