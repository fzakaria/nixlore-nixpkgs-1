From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fantasy and Cursive fonts not included in fonts.enableDefaultPackages
Date: Wed, 10 Apr 2024 01:17:44 +0000
Message-ID: <302980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`fonts.enableDefaultPackages` does not include Fantasy fonts or Cursive Fonts for the web even if fontconfig have them defined.
This means that if a website use the css arguments `font-family: fantasy;` or `font-family: cursive;` without importing a font, they will fallback to Sans-serif.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Use `fonts.enableDefaultPackages = true;` on a system without any custom fonts
2. Use `fc-match fantasy` or `fc-match cursive` to see what font is used
2.bis Visit this [codepen](https://codepen.io/viralhel/pen/mdgLqKQ) or whatever website website using these font-family
3. Install any of the fonts used by fontconfig or install [nur.repos.mikilio.ttf-ms-fonts](https://github.com/nix-community/nur-combined/tree/master/repos/mikilio/pkgs/ttf-ms-fonts/default.nix#L34) from the NUR

### Expected behavior
`fonts.enableDefaultPackages` should install any of aliases fonts defined by fontconfig. For fantasy, those are _Bauhaus Std,_ _Cooper Std_, _Copperlate Gothic Std_, _Impact_. For cursive, those are _Comic Sans MS_, _Zapf Chancery Std_, _Zapfino_.

**OR**

change the fontconfig aliases for the fantasy and cursive faces with custom added fonts

### Screenshots
codepen without the fonts
![font-familyNixOS24 05](https://github.com/NixOS/nixpkgs/assets/52257781/b95a238e-801b-412b-8af5-306450f928ad)
codepen with the ms-fonts
![font-familyNixOS24 05_fixed](https://github.com/NixOS/nixpkgs/assets/52257781/7b893c67-0cfb-4e1b-95a9-d0aea9b26c0d)

### Additional context
I found the fonts asked by fontconfig at `/usr/share/fontconfig/conf.avail/45-latin.conf` in the current nixos derivation

### Notify maintainers

@SuperSandro2000 @nbraud

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05pre604424.d8fe5e6c92d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302980
