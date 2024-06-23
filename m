From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use Blu-ray menus in VLC due to error complaining Java is missing
Date: Sun, 23 Jun 2024 09:01:24 +0000
Message-ID: <321924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321924
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to get Bluray menus working in VLC due to it being unable to find Java and reporting:
```
Java required:
This Blu-ray disc requires Java for menus support.Java was not found on your system.
The disc will be played without menus.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an overlay using:
```nix
bluray-playback = final: _prev: {
  libbluray = _prev.libbluray.override {
    withAACS = true;
    withBDplus = true;
    withJava = true;
  };
};
```
2. Use the overlay in your Nix overlays.
3. Install VLC
4. Load a bluray disk into the drive and open it via going to Media -> Open Disc then selecting Blu-ray then after ensuring the `No disc menus` checkbox is not ticked click the Play button.
5. You will then be presented with the error message:
```
Java required:
This Blu-ray disc requires Java for menus support.Java was not found on your system.
The disc will be played without menus.
```
6. I have also tried setting:
```nix
environment = {
  variables = {
    JAVA_HOME = "${pkgs.jdk}";
  };
};
```
### Expected behavior
Java would be found by VLC and then Blu-ray menus would load and work without throwing an error in VLC.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/1176328/0d98d10d-c5e9-4774-b666-ba09c31a27ae)

### Additional context
N/A

### Notify maintainers

@AndersonTorres
@alois31
@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5-cachyos, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321924
