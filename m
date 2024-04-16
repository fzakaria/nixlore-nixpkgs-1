From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lisp modules - removal of previous variants
Date: Tue, 16 Apr 2024 23:14:41 +0000
Message-ID: <304656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304656
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NixOS/lisp .

The proposal is the following: to remove both `pkgs/development/lisp-modules-obsolete` and `pkgs/development/lisp-modules-new-obsolete`.

Code in `pkgs/development/lisp-modules-obsolete` contains a packaging framework based on a `common-lisp.sh` wrapper. It's available as the `lispPackages` attribute, among others. It was marked for removal in version 23.05 "Stoat", because another framework was accepted (see thread: https://github.com/NixOS/nixpkgs/pull/218870). That one uses `makeWrapper` and added a chapter to the nixpkgs manual. It's available as `sbcl.pkgs` and `sbcl.withPackages`, among others. Code in `pkgs/development/lisp-modules-new-obsolete` is a leftover prototype of that (see thread: https://github.com/NixOS/nixpkgs/pull/170149).

Removing these should decrease the size of nixpgks tarball by 497 KiB, which was measured by comparing these two tarballs: [first](https://github.com/uthar/nixpkgs/archive/lisp-remove-old-variants.tar.gz), [second](https://github.com/uthar/nixpkgs/archive/master.tar.gz). On the other hand, removal will break current setups. Also, the deprecation notice can be considered "hidden" deep inside of 23.05 release notes (there was no explicit section for deprecations as in e.g. 23.11). It was also not specific about what exactly will be removed, and use of the deprecated attributes did not start printing warnings.

Please comment if you agree that these should be removed. If so, below are three possible ways to achieve that. Do you see other approaches? 

1. Replace the lispPackages and similar attributes with a runtime warning - schedule removal step for a future release.

   (Reason to do that is to communicate the deprecation better than in 23.05. On the other hand, if there is zero users, it's not necessary.)

2. Remove lisp-modules-obsolete and lisp-modules-new-obsolete directories. Replace the lispPackages and similar attributes with a runtime error.

   (Reason to do that is to communicate (in addition to the release note) what should be used instead of the removed attributes.)

3. Remove lisp-modules-obsolete and lisp-modules-new-obsolete directories. Entirely remove the lispPackages and similar attributes from all-packages.nix.

   (Reason to do that is to remove as much code as possible.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304656
