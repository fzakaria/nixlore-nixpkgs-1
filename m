From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Thu, 13 Feb 2025 21:35:23 +0000
Message-ID: <381864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do a couple of things here:
- After [`gtk` was fixed](https://github.com/NixOS/nixpkgs/pull/381415), I checked on https://github.com/NixOS/nixpkgs/pull/381264/commits/34fc7fce0d3e4f90f4bc3c622f8bbe761027098e#r1951591915 and https://github.com/NixOS/nixpkgs/pull/381006#discussion_r1949971528 again and made the necessary / possible adjustments.
- I moved some `markBroken` calls from `configuration-common.nix` to `broken.yaml` instead - I assume those have only been in there for historical reasons?
- Removed some duplicates from `broken.yaml`.
- Probably the most controversial here: I removed some configuration for packages which are marked broken anyway. There's plenty more of that, but I focused on the stuff that contains the least specific knowledge that might be lost that way - jailbreaks. Whenever somebody wants to unbreak one of those packages, they'll have to look at that in detail anyway, so there is no point in keeping jailbreaks around. The situation is a little bit different for `dontCheck` - and then a lot different for stuff in the other configuration files. Thus, I didn't touch that.
- Double check that all those broken packages that I removed the config for were actually broken - and found two which built fine, so unbroke them. 

## Things done

Build on `haskellPackages` where appropriate.

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381864
base-commit: bb9e2af866102976797da9cda264a7e97959c40d
