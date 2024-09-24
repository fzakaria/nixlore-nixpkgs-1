From: "HVinther" <HVinther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Errors when loading RCDT provided by rPackages.RCDT
Date: Tue, 24 Sep 2024 13:20:03 +0000
Message-ID: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213
X-GitHub-Login: HVinther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The R package RCDT does not load properly. In a terminal R session, the package unexpectedly provides a prompt, when attempting to load the package with `library("RCDT")`. Entering a string just gives a new prompt. Entering an integer gives a segmentation fault.

When attempting the same inside the console of the ide positron, the package does load and is useable, but it gives a warning about the author string.

When trying to load the package using callr (used in pipeline tools such as targets), the call errors out and also gives the warning message described above.

The three scenarios can be seen in the screenshots.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create temporary enviroment `nix-shell -p R rPackages.callr rPackages.RCDT`
2. Enter an R session `R`
3. Call `library("RCDT")`

Alternatively
1. Create temporary enviroment `nix-shell -p R rPackages.callr rPackages.RCDT`
2. Enter the ide Positron
3. Call `library("RCDT")` in the console

Alternatively
1. Create temporary enviroment `nix-shell -p R rPackages.callr rPackages.RCDT`
2. Enter the ide Positron
3. Call `callr::r(\(x){version},package = "RCDT")` in the console

### Expected behavior
Package loads with no errors or warnings. Expected behaviour can be seen by installing the docker image rocker/r2u and then installing RCDT and callr inside the image using `install.packages`.

### Screenshots
**In terminal session:**
![image](https://github.com/user-attachments/assets/97c80967-0665-4b4f-8c9a-41b3ceaeaaa0)

**In positron ide:**
![image](https://github.com/user-attachments/assets/40621eb9-311d-4034-9e06-43428a9bf75c)

**Using with callr in positron ide:**
![image](https://github.com/user-attachments/assets/25045451-500e-4794-b668-d83020e9fec3)

### Additional context
Issue originally discovered when using the `{rix}` for R and thus reported in (https://github.com/ropensci/rix/issues/329#issue-2545276361) but found to persist using just nix.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.11-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - nixpkgs: `/home/hvl/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344213
