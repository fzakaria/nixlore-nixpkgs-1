From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stirling-PDF OCR not working
Date: Wed, 25 Dec 2024 23:08:09 +0000
Message-ID: <368222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368222
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Stirling-PDF does not support OCR out of the box. While checkboxes for various languages are displayed, an internal server error prompts failure upon execution. Looking into the configuration, the Tessdata (datasets for OCR) seems to be expected to be in `/usr/share/tessdata`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install Stirling-PDF with `services.stirling-pdf.enable = true;`
2. Go to `http://localhost:8080/ocr-pdf`
3. Check any box
4. Press the button `Process PDF with OCR`

## Expected behavior

Installations using Docker worked without any problems, after Tessdata has been installed. However, this is a manual process. I would expect this package to be bundled with the data by default or expose an additional flag for activation.

## Screenshots

![Error](https://github.com/user-attachments/assets/3c5e64e8-2e62-46cc-be1b-e44f6beb1a66)

## Metadata

```zsh
~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.711815.1807c2b91223`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

## Notify maintainers

@TomaSajt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368222
