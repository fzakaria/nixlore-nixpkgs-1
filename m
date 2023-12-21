From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] wordpressPackages: fix extensibility implementation bug
Date: Thu, 21 Dec 2023 01:00:00 +0000
Message-ID: <275751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275751
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

Recently, the set of wordpress plugins (and themes) [was refactored](https://github.com/NixOS/nixpkgs/pull/209002/files#diff-e90349d673d80a4089a94ec946a314282f197cb3d431436a633ecd203fab0c8aR85) to better support "third party" plugins/themes that weren't being bundled and distributed by Wordpress (and thus didn't really fit the pattern for packaging that was in use).

Alas, this implementation had a bug though:  The newly added thirdparty packages were being added to the package set *after* the package set had been made extensible, but via an attrset update, *not* via the correct extension method.  This means any future extensions of the package set immediately lose the thirdparty additions!

The fix is to do the "merge the packages" operation *before* we make the package set extensible, not afterwards.  Alternatively, we could have used the extension method to add the thirdparty packages.

Example to demonstrate.  The problem is clearly visible with the theme `geist` and the plugin `civicrm` disappearing.

Before this change:
Before
```
nix-repl> lib.attrNames pkgs.wordpressPackages.themes
[ "__unfix__" "extend" "geist" "twentynineteen" "twentytwenty" "twentytwentyone" "twentytwentythree" "twentytwentytwo" ]

nix-repl> lib.attrNames (pkgs.wordpressPackages.themes.extend (_: _: {}))
[ "__unfix__" "extend" "twentynineteen" "twentytwenty" "twentytwentyone" "twentytwentythree" "twentytwentytwo" ]

nix-repl> lib.attrNames pkgs.wordpressPackages.plugins
[ "__unfix__" "add-widget-after-content" "akismet" "antispam-bee" "async-javascript" "breeze" "civicrm" "co-authors-plus" "code-syntax-block" "cookie-notice" "disable-xml-rpc" "embed-extended" "extend" "gutenberg" "hello-dolly" "hkdev-maintenance-mode" "jetpack" "jetpack-lite" "lightbox-photoswipe" "login-lockdown" "mailpoet" "merge-minify-refresh" "opengraph" "simple-login-captcha" "static-mail-sender-configurator" "tc-custom-javascript" "webp-converter-for-media" "webp-express" "wordpress-seo" "worker" "wp-change-email-sender" "wp-fastest-cache" "wp-gdpr-compliance" "wp-mail-smtp" "wp-statistics" "wp-swiper" "wp-user-avatars" "wpforms-lite" ]

nix-repl> lib.attrNames (pkgs.wordpressPackages.plugins.extend (_: _: {}))
[ "__unfix__" "add-widget-after-content" "akismet" "antispam-bee" "async-javascript" "breeze" "co-authors-plus" "code-syntax-block" "cookie-notice" "disable-xml-rpc" "embed-extended" "extend" "gutenberg" "hello-dolly" "hkdev-maintenance-mode" "jetpack" "jetpack-lite" "lightbox-photoswipe" "login-lockdown" "mailpoet" "merge-minify-refresh" "opengraph" "simple-login-captcha" "static-mail-sender-configurator" "tc-custom-javascript" "webp-converter-for-media" "webp-express" "wordpress-seo" "worker" "wp-change-email-sender" "wp-fastest-cache" "wp-gdpr-compliance" "wp-mail-smtp" "wp-statistics" "wp-swiper" "wp-user-avatars" "wpforms-lite" ]

```
After this change:
```

nix-repl> lib.attrNames pkgs.wordpressPackages.themes
[ "__unfix__" "extend" "geist" "twentynineteen" "twentytwenty" "twentytwentyone" "twentytwentythree" "twentytwentytwo" ]

nix-repl> lib.attrNames (pkgs.wordpressPackages.themes.extend (_: _: {}))
[ "__unfix__" "extend" "geist" "twentynineteen" "twentytwenty" "twentytwentyone" "twentytwentythree" "twentytwentytwo" ]

nix-repl> lib.attrNames pkgs.wordpressPackages.plugins
[ "__unfix__" "add-widget-after-content" "akismet" "antispam-bee" "async-javascript" "breeze" "civicrm" "co-authors-plus" "code-syntax-block" "cookie-notice" "disable-xml-rpc" "embed-extended" "extend" "gutenberg" "hello-dolly" "hkdev-maintenance-mode" "jetpack" "jetpack-lite" "lightbox-photoswipe" "login-lockdown" "mailpoet" "merge-minify-refresh" "opengraph" "simple-login-captcha" "static-mail-sender-configurator" "tc-custom-javascript" "webp-converter-for-media" "webp-express" "wordpress-seo" "worker" "wp-change-email-sender" "wp-fastest-cache" "wp-gdpr-compliance" "wp-mail-smtp" "wp-statistics" "wp-swiper" "wp-user-avatars" "wpforms-lite" ]

nix-repl> lib.attrNames (pkgs.wordpressPackages.plugins.extend (_: _: {}))
[ "__unfix__" "add-widget-after-content" "akismet" "antispam-bee" "async-javascript" "breeze" "civicrm" "co-authors-plus" "code-syntax-block" "cookie-notice" "disable-xml-rpc" "embed-extended" "extend" "gutenberg" "hello-dolly" "hkdev-maintenance-mode" "jetpack" "jetpack-lite" "lightbox-photoswipe" "login-lockdown" "mailpoet" "merge-minify-refresh" "opengraph" "simple-login-captcha" "static-mail-sender-configurator" "tc-custom-javascript" "webp-converter-for-media" "webp-express" "wordpress-seo" "worker" "wp-change-email-sender" "wp-fastest-cache" "wp-gdpr-compliance" "wp-mail-smtp" "wp-statistics" "wp-swiper" "wp-user-avatars" "wpforms-lite" ]

```
## Things done

- Built on platform(s)
  - [] x86_64-linux
  - [X] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275751
base-commit: bb881a68c1174d38ee466a35f5e23d03a938b186
