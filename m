From: "MadnessASAP" <MadnessASAP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Security certificates module
Date: Mon, 15 Jul 2024 22:26:42 +0000
Message-ID: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Provide a framework for runtime generation of TLS certificates using 1 or more interchangeable certificate authorities/services. It allows for services that require certificates to provide a specification and for the user to customize that specification as well as assign a default and per-certificate authority.

All options exist under `security.certificates` and are mostly (well?) documented and relatively straightforward. 

Currently there is a `local` authority that will generate a root certificate and then issue requested certificates from it, and a `vault` authority that will request certificates from a Hashicorp Vault server. Both are WIP with some important features missing. However both are also passing all the tests that I have written (that being the ones I know they pass).

Currently a draft as I am at a point where external eyeballs and comments would be greatly appreciated as I start to polish this into something useful. 

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327498
base-commit: 8c4dc69b9732f6bbe826b5fbb32184987520ff26
