From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission web interface no longer work out of the box
Date: Sat, 06 Jan 2024 01:24:54 +0000
Message-ID: <279049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279049
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If one installs the transmission service and go to the web interface it wont work, see screenshot.
transmission default web interface no longer work out of the box, one has to set the path to the skins before.
`webHome = "${pkgs.transmission}/share/transmission/web";
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable transmission service
2. go to localhost:9091/transmission/web
3. See the webpage says missing files

### Expected behavior
I expect to see a web interface that allows me to interact with transmission

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/1679039/54a24e0b-8533-4534-b17f-35f33ce80ffb)

### Additional context
A line in transmission.nix, was introduced which to make it easier to point to different web skins I think. But if it isnt set; an empty environment variable is created instead which Im guessing blocks transmission from using its default web skin
`      environment.TRANSMISSION_WEB_HOME = lib.optionalString (cfg.webHome != null) cfg.webHome;
`
Im thinking the solution if the webHome variable isnt set either the env var is removed, or it should default to the packages web skins

### Notify maintainers
@al3xtjames @JulienMalka
(Sorry If I didnt get the right maintainers, the mappings from git to github is guesswork)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre565234.bd645e8668ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279049
