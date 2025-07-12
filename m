From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager: missing udev rules
Date: Sat, 12 Jul 2025 01:42:48 +0000
Message-ID: <424484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424484
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

See https://github.com/Yubico/yubikey-manager/issues/686, and in particular https://github.com/Yubico/yubikey-manager/blob/main/doc/Device_Permissions.adoc.

The predecessor package ships udev rules https://github.com/NixOS/nixpkgs/blob/9807714d6944a957c2e036f84b0ff8caf9930bc0/pkgs/by-name/yu/yubikey-personalization/package.nix#L55

### Steps to reproduce

1. Install yubikey-manager
2. Configure otp slot 2 for challange-response (!this will override previous slot configuration!): `ykman otp chalresp --generate 2`
3. Try to use `ykman otp calculate 2 c0fe`
    Get 
    ```
    ERROR: The connection type required for this command is not supported/enabled on the YubiKey.
    ```

### Expected behaviour

I'd expect the udev rules to be available and possibly an option to enable them

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@benley @Lassulus @pinpox @NickCao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424484
