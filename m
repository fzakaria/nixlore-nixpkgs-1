From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 24.11 keepassxc secret service integration using pinentry-gtk2 broken due to package upgrade
Date: Mon, 02 Dec 2024 16:42:04 +0000
Message-ID: <361151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361151
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I am using keepassxc to manage secrets on my system. I was using `pkgs.pinentry-gtk2` to enter my gpg password, because it was the only version that allowed autofill from a password manager for some reason. 24.11 updated pinentry-gtk2, which removed this functionality, so I was greeted by the pinentry program instead of keepassxc. This means I have to manually copy the password from keepassxc to the pinentry program and defeats the purpose of using the legacy version of pinentry.

[Blog where I found this hack](https://avaldes.co/2020/01/28/secret-service-keepassxc.html)

This is most likely (from my understanding) an upstream issue, but I am creating an issue here in the off chance that someone knows what a more canonical way to do this would be, or that some downstream configuration broke this. Basically, I want gpg to get the password from keepassxc's secret service.

## Steps To Reproduce

- set `programs.gnupg.agent.pinentryPackage = pkgs.pinentry-gtk2`
- install on `24.05`
- note that when pinentry is invoked there is a check mark to save in password manager
- install on `24.11`
- note that when pinentry is invoked this check mark has disappeared, and if it was previously opening keepassxc instead opens pinentry

## Expected behavior

I expected password manager integration to continue working in the gtk2 version of pinentry

## Screenshots

![pinentry-gtk-2](https://github.com/user-attachments/assets/f1efc3ae-bb28-4a98-abbb-8a4a94cb0d89)

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710050.62c435d93bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

## Notify maintainers

@fpletz @tomodachi94 @trofi @lheckemann  @SuperSandro2000 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361151
