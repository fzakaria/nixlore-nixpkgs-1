From: "demoraescosta" <demoraescosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yazi: yazi fails to extract .rar files. 7zip exits with code 2.
Date: Sat, 28 Jun 2025 22:09:46 +0000
Message-ID: <420866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420866
X-GitHub-Login: demoraescosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to extract a rar file on my NixOs system always fails, hanging at 99%. The process reports the following error:
```
Failed to run the plugin:
runtime error: 7zip exited when extracting '/home/andre/tmp/onetweak/OneTweak for Fallout New Vegas-59266-.rar', error code 2
stack traceback:
	[C]: in function 'error'
	?: in upvalue '?'
	?: in method 'try_with'
	?: in function <?:14>
```
I believe this is caused by the yazi package definition depending on the _7zz package, instead of the rar compatbile _7zz-rar package. https://github.com/NixOS/nixpkgs/blob/30e2e2857ba47844aa71991daa6ed1fc678bcbb7/pkgs/by-name/ya/yazi/package.nix#L11

### Steps to reproduce

1. Install the yazi package
2. Attempt to open any .rar file

### Expected behaviour

yazi should extract the contents of the file

### Screenshots

_No response_

### Relevant log output
```console
Failed to run the plugin:
runtime error: 7zip exited when extracting '/home/andre/tmp/onetweak/OneTweak for Fallout New Vegas-59266-.rar', error code 2
stack traceback:
	[C]: in function 'error'
	?: in upvalue '?'
	?: in method 'try_with'
	?: in function <?:14>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@eljamm @khaneliman @linsui @matthiasbeyer @uncenter @XYenon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420866
