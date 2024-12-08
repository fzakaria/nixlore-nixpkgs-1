From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron: difference between `electron-source.electron.headers` and `electron-bin.headers`
Date: Sun, 08 Dec 2024 20:00:25 +0000
Message-ID: <363349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363349
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Seems like `electron-source.electron.headers` is just using the headers from inside `src/third_party/electron_node`

## Steps To Reproduce

Steps to reproduce the behavior:

1. Unpack both `electron-source.electron.headers` and `electron-bin.headers`
2. run `diff -r -u node_headers/ node-v20.18.0/`
3. see many differences

## Expected behavior

the two directories are identical

## Additional context

Noticed this while packaging an electron app: https://github.com/NixOS/nixpkgs/pull/362637

The package uses `electron-rebuild`, which detects if `npm_config_nodedir` is set, and uses that instead of downloading the electron headers. (It is set by default to `${nodejs}` if you use `npmConfigHook`)

One of the dependencies actually used a native module that needed a header file which was different between node and electron.

I unpacked `electron-source.headers` and set it as `npm_config_nodedir`, but it didn't work when I tried to run the program:
`_ZN2v89Exception9TypeErrorENS_5LocalINS_6StringEEE` is a node-only symbol, because `electron-source.electron.headers` contains headers only for the node ABI.
However, `electron-bin.headers` worked perfectly:
`_ZN2v89Exception9TypeErrorENS_5LocalINS_6StringEEENS1_INS_5ValueEEE` is the symbol that's present in the `electron` executable

## Metadata

## Notify maintainers

@yayayayaka @teutat3s

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363349
