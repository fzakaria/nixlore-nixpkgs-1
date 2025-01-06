From: "parnavh" <parnavh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeconnect: broken on sway
Date: Mon, 06 Jan 2025 15:37:18 +0000
Message-ID: <371475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371475
X-GitHub-Login: parnavh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

- Unable to share websites from phone to desktop via the share menu
- Error while sending files and folders

## Steps To Reproduce

Steps to reproduce the behavior:

Install kdeconnect

```nix
programs.kdeconnect.enable = true;
```

or via home manager 
```nix
home-manager.users.username.services.kdeconnect.enable = true;

networking.firewall = rec {
  allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
  allowedUDPPortRanges = allowedTCPPortRanges;
};
```

## Expected behavior

- Sharing website from a browser on phone should open the website on the browser of the nixos system, but results in: `Unable to detect a web browser to launch [url]` in the journal.

- Sending a file from desktop to phone, should just work. Instead while sending a file, it sends an error notification instead of received file, but the file still gets transferred successfully. While sending a folder, only the parent folder gets created and the same error notification is sent, this time aborting the file transfer. Error notification content: `Failed receiving file from [desktop]`

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`

## Notify maintainers

@ilya-fedin 
@K900 
@LunNova 
@mjm 
@NickCao 
@SuperSandro2000 
@ttuegel 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371475
