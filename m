From: "Saiv46" <Saiv46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zapret: Cannot build with nftables-enabled firewall
Date: Wed, 11 Dec 2024 14:15:37 +0000
Message-ID: <364243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364243
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using [`zapret`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/zapret.nix) package with nftables enabled, following error will occur on evaluation.
```
extraCommands is incompatible with the nftables based firewall: iptables -t mangle -I POSTROUTING -p tcp -m multiport --dports 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num 200 --queue-bypass
```
## Configuration To Reproduce
```nix
{
  config.networking.nftables.enable = true;
  services.zapret.enable = true;
  services.zapret.params = [
    "--dpi-desync=split2"
    "--dpi-desync-split-tls=sni"
  ];
}
```
## Workaround
TODO

## Expected behavior

`zapret` package should switch to nftables rules or throw an error.

## Logs
```
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - extraCommands is incompatible with the nftables based firewall: iptables -t mangle -I POSTROUTING -p tcp -m multiport --dports 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num 200 --queue-bypass
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source
```
## Notify maintainers

- @Nishimara

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364243
