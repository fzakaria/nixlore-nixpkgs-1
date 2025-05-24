From: "lig3" <lig3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio: `Exec` of `.desktop` file point to wrong path
Date: Sat, 24 May 2025 08:36:57 +0000
Message-ID: <410444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410444
X-GitHub-Login: lig3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In freedesktop entry file (`rstudio.desktop`) built up, `Exec` field does not point to binary executable path of RStudio, where it is expected to direct to. 

On GNOME desktop environment, this causes desktop entry for RStudio not created correctly. User can still launch RStudio from command line, though. 

### Steps to reproduce

Steps below are based on fresh install of NixOS 25.05 with GNOME desktop environment. Install RStudio from nixpkgs (`nix-env -iA nixos.rstudio` or via `configuration.nix`). 

```
$ cat .nix-profile/share/applications/rstudio.desktop
[Desktop Entry]
Exec=/nix/store/8gxpln3sy99ahmgc7qrdivy3xyap4mvs-RStudio-2024.12.1+563/lib/rstudiorstudio %F
Icon=rstudio
Type=Application
Terminal=false
Name=RStudio
Categories=Development;IDE;
MimeType=text/x-r-source;text/x-r;text/x-R;text/x-r-doc;text/x-r-sweave;text/x-quarto-markdown;text/x-r-markdown;text/x-r-html;text/x-r-presentation;application/x-r-data;application/x-r-project;application/x-rdp-rsp;text/x-r-history;text/x-r-profile;text/x-tex;text/x-markdown;text/css;text/javascript;text/x-chdr;text/x-csrc;text/x-c++hdr;text/x-c++src;

$ which /nix/store/8gxpln3sy99ahmgc7qrdivy3xyap4mvs-RStudio-2024.12.1+563/lib/rstudiorstudio
which: no rstudiorstudio in (/nix/store/8gxpln3sy99ahmgc7qrdivy3xyap4mvs-RStudio-2024.12.1+563/lib)
```

### Expected behaviour

`Exec` should point to correct path

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802216.55d1f923c480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/d80nam6875kvkf1l5wcmvz33f0n640zd-nixos-25.05.802216.55d1f923c480/nixos`

### Notify maintainers

@ciil @cfhammill @TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410444
