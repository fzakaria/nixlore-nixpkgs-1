From: "424778940z" <424778940z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There is no way to let nixpkgs.buildPackages.fetchurl which is curl to use proxy
Date: Thu, 26 Dec 2024 10:06:12 +0000
Message-ID: <368285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368285
X-GitHub-Login: 424778940z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:
It's never worked for me, here is what I have done:
1. Set environment vars http_proxy/all_proxy/etc. before nix-shell -vvv, NOT WORKING
2. Set environment for nix-daemen service or conf files, reload and restart, NOT WORKING
3. Set environment var NIX_CURL_FLAGS and curlOpts before nix-shell -vvv, NOT WORKING
4. Edit /nix/store/x0ag6np5wri37aiyzqaq676wnwfm52wx-nixpkgs/nixpkgs/pkgs/build-support/fetchurl/builder.sh, put curl options in the actual script, WORK

## Expected behavior

I expect curl used during nix-shell build actually RESPECT proxy settings, I spend HOURS to research how to get it done in a proper way, but there is no such document/option/api to make it happen, other than modify the actual shell script.

I can't understand why a simple network configuration could be this difficult to achive, and why there are so many different places I have to set the proxy, why it is not unified? Is this why your package called flakes?

## Screenshots
N/A

## Additional context
N/A

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368285
