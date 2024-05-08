From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canon-cups-ufr2 5.70 prints blank pages for Canon MF743CDW
Date: Wed, 08 May 2024 02:53:37 +0000
Message-ID: <310013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310013
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to print using the canon-cups-ufr2 print driver version 5.70, no pages are output, and the printer job log (printer web UI, not CUPS) shows the job succeeding, but with zero pages.  I believe it's due to a segfault in cnrsdrvufr2, the binary which converts to the ufr2 language the printer understands

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install canon-cups-ufr2
2. Add network printer to CUPS, using the manufacturer Canon, and model MF743CDW UFR II
3. Try to print anything

### Expected behavior
Print output

### Screenshots
N/A

### Additional context
As a workaround, I enabled IPP and Mopria on the printer web interface, and added the printer to CUPS at the url ipp://<my_printer_address>/ipp/print and selected the driver Canon->IPP Everywhere, which allows me to print with less functionality (the two-sided printing doesn't seem to be supported).

I also tried updating the driver to 5.90, but that version has the same problem.

### Notify maintainers
@lluchs

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nixpath/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310013
