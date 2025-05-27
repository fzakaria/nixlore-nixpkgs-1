From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-console: crashes when maximizing
Date: Tue, 27 May 2025 22:28:10 +0000
Message-ID: <411554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411554
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

gnome-console crashes on relaunch after closed maximized.

### Steps to reproduce

Install vanilla nixOS gnome version in a VM from downloaded ISO.
Open gnome-console from apps dock.
Put it maximized mode.  (winKey + upKey ; or double click on the top bar)
Close gnome-console while maximized. (`exit`or `ctrl + D`)
Try relaunch gnome-console from apps dock -> now this will crash every time you try to launch it.

---

**temporary correction:**
Open `XTerm`,  run `dconf reset -f /org/gnome/Console/`.
Now console will launch normally again.
Reproduce the the steps above, and will crash again.



### Expected behaviour

Relaunch gnome-console after closed when maximized.

### Screenshots

_No response_

### Relevant log output

```console
when console is unable to launch, try launch from Xterm running `kgx`, the error message is:
`Segmentation fault`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ch2ccimw448szzgnlbzzmlf8jx62lw6z-nixos-25.05.802491.7c43f080a7f2/nixos`


### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 @zhaofengli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411554
