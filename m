From: "sylvainf911" <sylvainf911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: kea DHCP need Subnet ID in configuration for NixOS 24.11
Date: Mon, 09 Dec 2024 15:09:09 +0000
Message-ID: <363607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363607
X-GitHub-Login: sylvainf911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When upgrading from NixOS 24.05 to 24.11, Kea DHCP Server did not start anymore.

The errror `subnet configuration failed: missing parameter 'id'` in the logs shows the problem. `id` parameter is now mandatory in version 2.6.

## Proposal

Add a in the changelog of 24.11 that you need to add the subnet id on each subnet section.
```
services.kea.dhcp4 = {                                                                                                                                                                                             
  enable = true;                                                                                                                                                                                                   
  settings = {                                                                                                                                                                                                     
    subnet4 = [                                                                                         
      {                                                                                                 
        id = 1;                       
        subnet = "192.168.1.0/24";
      }
    ];
  };
};
```
Reference: https://kb.isc.org/docs/changes-to-be-aware-of-when-migrating-to-kea-2-6-0

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363607
