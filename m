From: "johnnywalker" <johnnywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handle error responses when fetching NPM dependencies
Date: Thu, 21 Mar 2024 22:38:32 +0000
Message-ID: <297860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297860
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`prefetch-npm-deps` (used by `fetchNpmDeps` and `buildNpmPackage`) does not check response status when fetching dependencies. This tool uses the `isahc` library for HTTP requests which does not generally throw errors for 4xx or 5xx responses.

From https://docs.rs/isahc/latest/isahc/error/struct.Error.html:

> Note that errors are typically caused by failed I/O or protocol errors. 4xx or 5xx responses successfully received from the server are generally not considered an error case.

Consequently, authentication errors (when using private packages) and server errors are not reported, making troubleshooting a bit difficult at times.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `prefetch-npm-deps` against lock file containing invalid URL or URL requiring authentication. Command will succeed while producing incorrect hash.

Full reproduction available at https://github.com/johnnywalker/prefetch-npm-deps-repro.

### Expected behavior
Command (`prefetch-npm-deps`) should fail when receiving a 4xx or 5xx response.

### Additional context
This issue was noted while trying to troubleshoot Nix configuration with `NIX_NPM_TOKENS` environment variable.

### Notify maintainers

@lilyinstarlight @winter

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/Users/johnny/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297860
