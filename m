From: "larstvei" <larstvei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc: `pandoc server` responds `Could not find data file data/data/abbreviations`
Date: Tue, 28 Jan 2025 23:05:39 +0000
Message-ID: <377637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377637
X-GitHub-Login: larstvei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am unable to run the `pandoc server` successfully. Any request to the server responds in `Could not find data file data/data/abbreviations`.

### Steps to reproduce

Pandoc server runs without errors:
```sh
λ nix run nixpkgs#pandoc -- server
Starting server on port 3030...
```
Then post a simple request:
```sh
λ curl -X POST http://localhost:3030 \
           -H "Content-Type: application/json" \
           -d '{
             "text": "# Hello Pandoc",
             "from": "markdown",
             "to": "html"
           }'
Could not find data file data/data/abbreviations
```
### Expected behaviour

Should respond with `<h1 id="hello-pandoc">Hello Pandoc</h1>`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I encountered the issue on macOS and have had a friend reproduce it on their Linux system. The problem occurs with `nix run` with `nix-shell -p pandoc` and when installed via nix. The problem does not occur when running a downloaded binary from jgm/pandoc.

Pandoc is configured to be built with [data files embedded](https://github.com/NixOS/nixpkgs/blob/24899eea991218f4cfa678024b0821268b9d9670/pkgs/development/tools/pandoc/default.nix#L9), but this doesn't seem to work.

I originally posed the issue as a discussion in jgm/pandoc: https://github.com/jgm/pandoc/discussions/10024.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/larstvei/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@maralorn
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377637
