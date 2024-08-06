From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: fix for SMART cmd error
Date: Tue, 06 Aug 2024 08:33:29 +0000
Message-ID: <321854.c2270698060@nixpkgs.nixlore.dev>
In-Reply-To: <321854@nixpkgs.nixlore.dev>
References: <321854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321854#issuecomment-2270698060
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 321854` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- snapraid

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

snapraid:

got build log for '/nix/store/gqivipcq1v7m5sg0acmd8faqgw6bgmsx-snapraid-12.3' from 'daemon'
When evaluating attribute ‘snapraid’:
warning: attribute-typo
A likely typo in the `VERSION` argument was found, did you mean `version`?

Near pkgs/tools/filesystems/snapraid/default.nix:21:3:
```
   |
21 |   VERSION = version;
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/snapraid/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
