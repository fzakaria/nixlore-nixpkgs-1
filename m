From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rrdtool: 1.8.0 -> 1.9.0
Date: Tue, 06 Aug 2024 04:54:37 +0000
Message-ID: <330953.c2270381106@nixpkgs.nixlore.dev>
In-Reply-To: <330953@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953#issuecomment-2270381106
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330953` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- kcollectd: log was empty
- ntopng: plain log <https://termbin.com/clt3>

10 packages built:

- collectd
- librenms
- mrtg
- munin
- nixpkgs-manual
- php81Extensions.rrd
- php82Extensions.rrd
- php83Extensions.rrd
- rrdtool
- smokeping

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

collectd:

got build log for '/nix/store/i3yxvwjy1i7p42yj3p1lh568d1f874ir-collectd-5.12.0' from 'daemon'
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

librenms:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.

munin:

got build log for '/nix/store/fxj358f9ycp0jhvh4y6gqbz8v40py47l-munin-2.0.76' from 'daemon'
When evaluating attribute ‘munin’:
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/monitoring/munin/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

nixpkgs-manual:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.
