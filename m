From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect Rust Toolchain for ucrtAarch64
Date: Thu, 21 Nov 2024 03:03:52 +0000
Message-ID: <357751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357751
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The rust targets that are generated for the ucartAarch64 system are incorrect, they current generate as below:
![image](https://github.com/user-attachments/assets/cbd1c3b0-0b13-4145-8749-353339bc1d72)

The rustc target they reference does not exist and the target used for Aarch64 Windows is gnullvm, so instead of the suffix being gnu it should be gnullvm.
Possibly this is an issue with the generation of these rust targets and if a system uses a LLVM / Clang compiler it should instead have the suffix of gnullvm.

## Expected behavior

The rust attr should be:
```nix
rust = {
    cargoEnvVarTarget = "AARCH64_PC_WINDOWS_GNULLVM";
    cargoShortTarget = "aarch64-pc-windows-gnullvm";
    rustcTarget = "aarch64-pc-windows-gnullvm";
    rustcTargetSpec = "aarch64-pc-windows-gnullvm";
};
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357751
