From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus: Can't open files
Date: Tue, 04 Feb 2025 06:46:46 +0000
Message-ID: <379277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379277
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Recently, opening files by double-clicking in Nautilus stopped working for me without any relevant change to my config that I'm aware of.

I am using Nautilus in sway WM. I have `nautilus` in `home.packages` (using `environment.systemPackages` has the same issue), but double-clicking JPEGs, or PDFs, for example, does not open the files in Eye of GNOME, or Evince, respectively. I have `eog` along with `nautilus` in `home.packages` and `programs.evince.enable = true`. I verified that I have mime configured correctly as `xdg-open file.pdf` as well as `gio open file.pdf` opens Evince as expected. I also tried opening the same files in Thunar and that works as expected. Maybe relatedly, the PDF thumbnailer is also broken (but not the JPEG one).

When trying to use the Open With... dialog in `nautilus` I'm only presented with the `font-manager` application being available for some reason. (That one I have also installed through `home.packages`.)

When double-clicking a file in Nautilus, I see `Couldn't call Modify on the PackageKit interface: no owner for PackageKit` error in systemd journal. I came across a similar issue being reported in Guix a few years ago [here](https://issues.guix.gnu.org/issue/39843). The difference being that double-clicking in Thunar works for me.

### Steps to reproduce

Try double-clicking a file in Nautilus to open it and instead be presented with a 

> Could Not Display “photo.png” There is no app installed for “PNG image” files

message.

### Expected behaviour

Open the file in the default application.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`
```

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379277
