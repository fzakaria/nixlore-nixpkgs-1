From: "dgiridharan" <dgiridharan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg cockpit: error enabling admin controls when using cockpit from a different machine within the same network
Date: Thu, 02 Jan 2025 04:20:00 +0000
Message-ID: <370118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370118
X-GitHub-Login: dgiridharan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Accessing Cockpit via the host IP from another device in the local network and enabling **Administrative Access** fails with the error:
```
Problem becoming administrator
Sudo: unable to run /nonexistent/libexec/cockpit-askpass: No such file or directory sudo: no password was
provided sudo: a password is required
```
## Steps To Reproduce
Steps to reproduce the behavior:
1. Configure Cockpit using the configuration provided below:
```
environment.systemPackages = with pkgs; [
  ...
  cockpit
  ...
];

services.cockpit = {
  enable = true;
  port = 9090;
  openFirewall = true;
  settings = {
    WebService = {
      AllowUnencrypted = true;
    };
  };
};
```
2. `sudo nixos-rebuild switch`
3. Access Cockpit via http://host-IP:9090 from another device on the local network. Login
4. Attempt to enable the **Administrative Access** using the `Turn on administrative access` button
5. Error!

## Expected behavior
Administrative Access should be enabled successfully when accessing Cockpit remotely through the host IP.

## Screenshots
![2024-12-24 16 36 32](https://github.com/user-attachments/assets/c0ca1ffa-06ad-4aca-9fc2-38bbf1b4d9fa)
![398494116-7f70d477-a921-40a0-891c-35e1538a548b](https://github.com/user-attachments/assets/802c9641-78ea-4110-8f5f-892d47f41e75)

## Additional context
I cross posed [here](https://github.com/cockpit-project/cockpit/discussions/17558#discussioncomment-11660916).  Discussion there could be helpful?

This could also be related to: https://github.com/NixOS/nixpkgs/issues/38161

## Metadata
Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241211.5a48e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/g9bw874w67bfsvg93szwnxxjxp4lphby-source`
 ```
## Notify maintainers

@lucasew

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370118
