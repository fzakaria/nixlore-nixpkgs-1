From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 08:48:25 +0000
Message-ID: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

While switch to github:NixOS/nixpkgs/nixpkgs-25.05-darwin system begins to warns:
```
trace: warning: vkravets profile: You are using
┃
┃   Home Manager version 25.05 and
┃   Nixpkgs version 25.11.
┃
┃ Using mismatched versions is likely to cause errors and unexpected
┃ behavior. It is therefore highly recommended to use a release of Home
┃ Manager that corresponds with your chosen release of Nixpkgs.
┃
┃ If you insist then you can disable this warning by adding
┃
┃   home.enableNixpkgsReleaseCheck = false;
┃
┃ to your configuration.
```
And system builds `darwin-system-25.11.e267693`

flake configs can be found here https://github.com/vkravets/nix-darwin-dot

### Steps to reproduce

just build system using darwin-rebuild
```
sudo darwin-rebuild build  --flake ~/.config/nix-darwin/.#vkravets-mac
```
### Expected behaviour

release versionm under nixpkgs-25.05-darwin branch should be 25.05

### Screenshots

_No response_

### Relevant log output
```console
$> sudo darwin-rebuild build  --flake ~/.config/nix-darwin/.#vkravets-mac                                  
Password:
building the system configuration...
trace: warning: vkravets profile: You are using

  Home Manager version 25.05 and
  Nixpkgs version 25.11.

Using mismatched versions is likely to cause errors and unexpected
behavior. It is therefore highly recommended to use a release of Home
Manager that corresponds with your chosen release of Nixpkgs.

If you insist then you can disable this warning by adding

  home.enableNixpkgsReleaseCheck = false;

to your configuration.

trace: evaluation warning: darwin.apple_sdk_11_0.SystemConfiguration: these stubs do nothing and will be removed in Nixpkgs 25.11; see <https://nixos.org/manual/nixpkgs/stable/#sec-darwin> for documentation and migration instructions.
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/vkravets/.config/nix/nix.conf:/Users/vkravets/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/vkravets/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wacks0d0x86b26ajcvxrz258c2jwfjas-lix-2.91.1/share`
 - nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source`
```
### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409677
