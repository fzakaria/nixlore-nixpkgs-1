From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openipmi: enable compile with openssl
Date: Sat, 08 Jun 2024 20:45:13 +0000
Message-ID: <318360.c2156177099@nixpkgs.nixlore.dev>
In-Reply-To: <318360@nixpkgs.nixlore.dev>
References: <318360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318360#issuecomment-2156177099
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 318360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- collectd
- openipmi
- openipmi.dev
- openipmi.lib
- openipmi.man

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

collectd:

got build log for '/nix/store/j3h90jhw3grwvw7as55nrdkriavvrc1h-collectd-5.12.0' from 'daemon'
When evaluating attribute ‘collectd’:
warning: build-tools-in-build-inputs
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/collectd/default.nix:35:3:
```
   |
35 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
