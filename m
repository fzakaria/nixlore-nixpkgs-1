From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magic-wormhole-transit-relay-0.2.1
Date: Thu, 11 Jul 2024 10:33:01 +0000
Message-ID: <326278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326278
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Declare something that have it as a dependency - I have not declared it or any specific python pkgs.

### Build log
```
┏━ 1 Errors: 
 ⋮ 
┃ 
┃          at /nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source/lib/attrsets.nix:1575:11:
┃ 
┃          1574|         || pred here (elemAt values 1) (head values) then
┃          1575|           head values
┃              |           ^
┃          1576|         else
┃ 
┃        … while evaluating the attribute 'value'
┃ 
┃          at /nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source/lib/modules.nix:821:9:
┃ 
┃           820|     in warnDeprecation opt //
┃           821|       { value = addErrorContext "while evaluating the option `${showOption …
┃              |         ^
┃           822|         inherit (res.defsFinal') highestPrio;
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃ 
┃        error: magic-wormhole-transit-relay-0.2.1 not supported for interpreter python3.12
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:15:48 after 8s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151

```
### Additional context

There was another [related issue](https://github.com/NixOS/nixpkgs/issues/325854), now it is closed, but my problem has not resolved.

### Notify maintainers

@mjoerg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326278
