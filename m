From: "ldesousa" <ldesousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mermaid-cli not functional - possibly missing dependencies
Date: Fri, 16 Aug 2024 15:59:10 +0000
Message-ID: <335148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335148
X-GitHub-Login: ldesousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The executable mmdc, provided by the [mermaid-cli](https://search.nixos.org/packages?channel=24.05&show=mermaid-cli&from=0&size=50&sort=relevance&type=packages&query=mermaid) package, fails with an error.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p mermaid-cli

$ mmdc

No input file specified, reading from stdin. If you want to specify an input file, please use `-i <input>.` You can use `-i -` to read from stdin and to suppress this warning.


Error: Failed to launch the browser process!
[0816/165219.308352:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/brdqw7gxkaadq3144in040jiil0j0jg3-chromium-127.0.6533.88-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.


TROUBLESHOOTING: https://pptr.dev/troubleshooting

    at ChildProcess.onClose (file:///nix/store/h6l4bxd7pgmh0n7jdrp4kbbj7wcq2i4d-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/@puppeteer/browsers/lib/esm/launch.js:253:24)
    at ChildProcess.emit (node:events:531:35)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)
```
### Expected behavior
The mmdc executable should not issue error messages.

### Additional context
The error message points to a troubleshooting page that indicates this error to be caused by missing dependencies.

### Notify maintainers

@javaes

@ysndr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9j1f45904jshhlsmb9ljqaxdkg86ajl2-nix-info
copying path '/nix/store/9j1f45904jshhlsmb9ljqaxdkg86ajl2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-40-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.2`
 - nixpkgs: `/home/lads/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335148
