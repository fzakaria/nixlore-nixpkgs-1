From: "louseifert" <louseifert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clicking on "Documentation" in Kickoff opens unrelated program Hydrogen
Date: Fri, 28 Mar 2025 01:46:33 +0000
Message-ID: <393884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393884
X-GitHub-Login: louseifert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When I click the the shortcut in KDE it pulls up hydrogen, since all the paths are locked down as far as my cursory analysis is concerned it seems unlikely that this was compromised through my system being directly attacked, I assumed a sha collision initially, but the paths have the application tag in them so if it was a collision it would be a fairly serious bug to get a different application name.  I will attempt to take a look at the code and see if there is a way that this could happen myself when I get a little more time.  
https://youtube.com/live/6zIll7S2r38
https://youtube.com/live/iZsuPJbz5Hk 
[errors.txt](https://github.com/user-attachments/files/19496674/errors.txt)

### Steps to reproduce

Installed nixos, installed hydrogen, ardour., firejail  then tried to open the documentation (which opened fine before this) might not be related and I haven't setup a test system to try and duplicate it yet, because I changed the default browser and it opened documentation again. 

### Expected behaviour

Clicking on the Nixos documentation link in the KDE menu opens hydrogen

### Screenshots

https://youtube.com/live/6zIll7S2r38
https://youtube.com/live/iZsuPJbz5Hk 

### Relevant log output

```console

```

### Additional context

 environment.systemPackages = [
    pkgs.hydrogen
    pkgs.firejail
    pkgs.ardour
  ];

I don't have a spare environment, at the very least the command 
xdg-mime query default text/html  takes several seconds to run on a 24 thread core system. 
Note that firefox was listed as the default webbrowser in KDE->Default Applications.


### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.716027.f0946fa5f1fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393884
