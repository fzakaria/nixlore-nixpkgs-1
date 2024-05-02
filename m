From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape aborted while exporting multiple PNG in parallel
Date: Thu, 02 May 2024 17:59:26 +0000
Message-ID: <308577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308577
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When forking multiple instances of Inkscape to export an SVG to PNG with different resolutions, some instances randomly abort with:
```console
terminate called after throwing an instance of 'Gio::DBus::Error'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an SVG:
```console
echo '<svg height="100" width="100">
  <circle cx="50" cy="50" r="40" stroke="black" stroke-width="3" fill="red" />
</svg>' > /tmp/img.svg
```
2. Export it to PNG forking multiple processe
```console
for i in $(seq 20); do
  inkscape /tmp/img.svg -o /tmp/${i}.png &
done 
```
### Expected behavior
Multiple PNG files.

### Notify maintainers
@jtojnar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308577
