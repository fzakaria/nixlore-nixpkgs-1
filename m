From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: native messaging hosts stopped working in 138
Date: Thu, 05 Jun 2025 11:34:38 +0000
Message-ID: <414205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414205
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Librewolf can no longer find native messaging hosts configured through NixOS / nix.

Librewolf searches for native messaging hosts in `$HOME/.librewolf/native-messaging-hosts` but the Firefox wrapper places them in `$HOME/.mozilla/native-messaging-hosts`: https://github.com/NixOS/nixpkgs/blob/8f1b52b04f2cb6e5ead50bd28d76528a2f0380ef/pkgs/applications/networking/browsers/firefox/wrapper.nix#L356

I think Librewolf's search path might have changed recently, see: https://github.com/nix-community/home-manager/issues/6635

Also, although Librewolf does have the `MOZ_SYSTEM` patch, the wrapper does not use it due to this conditional:
```
hasMozSystemDirPatch ? (lib.hasPrefix "firefox" pname && !lib.hasSuffix "-bin" pname),
```
I found that this fixes the problem, although I'm not sure if it's a good solution:
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c112851029c1..3a4a90b9c24b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12527,9 +12527,11 @@ with pkgs;
       ;
   };

-  librewolf = wrapFirefox librewolf-unwrapped {
+  librewolf = (wrapFirefox librewolf-unwrapped {
     inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
     libName = "librewolf";
+  }).override {
+    hasMozSystemDirPatch = true;
   };

   librewolf-bin = wrapFirefox librewolf-bin-unwrapped {
```
### Steps to reproduce
```
nix-build -E 'with import <nixpkgs> {}; pkgs.librewolf.override { nativeMessagingHosts = [ pkgs.browserpass ]; }'
```
or in NixOS:
```
programs.browserpass.enable = true;
```
### Expected behaviour

Librewolf should find native messaging hosts configured by nix.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.git.4b01a54d7611M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/home/dan/nixpkgs`

### Notify maintainers

@squalus @DominicWrege @fpletz @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414205
