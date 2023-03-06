From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `name` should be package name, not store path name
Date: Mon, 06 Mar 2023 11:05:49 +0000
Message-ID: <295034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295034
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

The name part of a store path an extra suffix that's human readable, unlike the rest of the path.
We use it to convey the package name, and usually the version as well.

However, because we tend to include the version as well, this means that in general, the package name is not equal to the store path name.

Currently the `.name` attribute of the package attribute set contains the store path name. This is surprising.

**Goal**

 - Make `pkg.name` contain the package name and nothing else
 - Make `pname` a `mkDerivation` implementation detail
 - Stretch goal: remove the need for `pname`; allow `name` and `version` to be specified, in such a way that they match the package attributes and the version gets added to the store path.
 - Clean up the package attribute set ahead of RFC 92 packages and multi-derivation packages (e.g. split output build)

**Refs**
 
 - Found again in 
   - https://github.com/NixOS/nixpkgs/pull/217243
 - Corresponds to `drv-parts` comment
   - https://github.com/DavHau/drv-parts/pull/19#issuecomment-1452018571
 - A cleaned up package attrset would be nice ahead of
   - https://github.com/NixOS/rfcs/pull/92
 - A discussion of the package attrset
   - https://github.com/NixOS/nix/issues/6507
 - Reading list
   - https://github.com/NixOS/rfcs/pull/35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295034
