From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xen: fix spurious ShellCheck warning
Date: Sat, 21 Sep 2024 16:25:50 +0000
Message-ID: <343528.c2365243932@nixpkgs.nixlore.dev>
In-Reply-To: <343528@nixpkgs.nixlore.dev>
References: <343528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343528#issuecomment-2365243932
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same `SC2016` messages pop up. Is it got disabled properly, or is such an `info` considered fatal?
```
In /nix/store/9acd5pn68s73d21vkjn8kl5h3ykavzsv-xenBootBuilder/bin/xenBootBuilder line 30:
mapfile -t preGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
                                                                                                              ^-- SC2016 (info): Expressions don't expand in single quotes, use double quotes for that.


In /nix/store/9acd5pn68s73d21vkjn8kl5h3ykavzsv-xenBootBuilder/bin/xenBootBuilder line 73:
        xenGen=$(echo "$gen" | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
                                   ^-- SC2016 (info): Expressions don't expand in single quotes, use double quotes for that.


In /nix/store/9acd5pn68s73d21vkjn8kl5h3ykavzsv-xenBootBuilder/bin/xenBootBuilder line 136:
mapfile -t postGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's_/loader/entries/nixos_/loader/entries/xen_g;s_^.*/xen_xen_g;s_.conf$__g')
                                                                                                               ^-- SC2016 (info): Expressions don't expand in single quotes, use double quotes for that.

For more information:
  https://www.shellcheck.net/wiki/SC2016 -- Expressions don't expand in singl...
error: builder for '/nix/store/q7p22gdmdkqpnqymm15kgwjdk4id1lqk-xenBootBuilder.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/08va25dxqyq69vkwyk6hnmyhl0ghgcxk-install-systemd-boot.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2zkhvwaf26iqmsijrmpwjbiyi6pax79r-nixos-system-xen-dom0-24.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q7bksgnlw2bqbcjz25w937zqn05s87b9-morph.drv' failed to build
Error while running `/run/current-system/sw/bin/nix-build /nix/store/pjbhydgi8mz4mk190i0r309r3ga1ihiz-morph-1.7.0-lib/eval-machines.nix --arg networkExpr /root/nixos-deployments/nixos-build-xen-test/morph.nix --argstr argsFile /tmp/morph-4126753695/morph-args.json --out-link /tmp/morph-4126753695/result --attr machines ...`: See above.
```
