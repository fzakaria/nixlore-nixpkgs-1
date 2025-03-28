From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Web Crypto API fails to execute on Darwin
Date: Fri, 28 Mar 2025 15:25:46 +0000
Message-ID: <394029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394029
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hello everyone,

Thanks to the community's support, Firefox on Darwin has recently been added — which is great!

I'm currently trying to manage my Firefox configuration using home-manager, but I’ve encountered some strange behavior that can be easily reproduced by running the following JavaScript in the console:
```javascript
self.crypto.getRandomValues(new Uint16Array(8));
```
This results in the following error:
```
Uncaught DOMException: The operation failed for an operation-specific reason
    <anonymous> debugger eval code:1
```
This error is related to the widely supported [Web Crypto API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Crypto_API) and causes many websites to crash or fail to load properly, including:

- [reddit login page](https://www.reddit.com/login)
- Firefox account login page (uses the `uuid` library)

### What I've tried so far:
- Removed all Firefox profiles → ❌ Issue persists
- Upgraded flake and tested with Firefox `163.0.1` and `163.0.2` → ❌ Issue persists
- Tried `firefox-esr` → ❌ Issue persists
- Installed Firefox via Homebrew → ✅ Issue resolved
- Use `firefox-bin` provided by [nixpkgs-firefox-darwin](https://github.com/bandithedoge/nixpkgs-firefox-darwin) → ✅ Issue resolved

I also searched GitHub and the web but couldn’t find a related bug report. Given how easily this can be reproduced and how critical the issue is, I’m wondering if I’m missing something obvious.

Any ideas or suggestions? Any help would be greatly appreciated!

### Steps to reproduce

Enable firefox on home-manager:
```nix
programs.firefox.enable = true;
```
Running the following JavaScript in the console
```javascript
self.crypto.getRandomValues(new Uint16Array(8));
```
This results in the following error:
```
Uncaught DOMException: The operation failed for an operation-specific reason
    <anonymous> debugger eval code:1
```
### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.3.0, macOS 15.3.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.24.12`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/9pczav9p5fbrd6adnnx6zrl73jbn6a6j-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@lovesegfault @mweinelt Could you help me figure out where this bug might be coming from?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394029
