From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Interface for optional unfree dependencies
Date: Tue, 21 Mar 2023 18:44:30 +0000
Message-ID: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

There are packages that have optional unfree dependencies.

As far as i know, there is no recommended and documented way to handle that.

A `enableUnfree` option is commonly used in nixpkgs, sometimes default to true, but mostly false.

This issue came up in https://github.com/NixOS/nixpkgs/pull/221861/files#r1143804170

cc @RaitoBezarius @alyssais

**Goal**

I think we need a documented way to handle this, so packages behave consistently.

I think good UX would be that optional unfree dependencies are used when my system allows it by `nixpkgs.config.allowUnfree` or for specific dependencies with `allowUnfreePredicate` or `allowlistedLicenses` etc.

Maybe you can move this logic to a nixpkgs library function, so the code in a package is simple.

It seem also useful to be able to allow it per package with an option like `enableUnfree`.

It might also be useful to have a package flavor installable as `packageUnfree`.

It should be simple and obvious how a user can install a package with optional unfree dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295032
