From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modules/programs/rio.nix: eval failure due to missing `lib.mdDoc`
Date: Wed, 17 Apr 2024 17:36:25 +0000
Message-ID: <304849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304849
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I just attempted a nixos-rebuild on commit 2fd19c8be2551a61c1ddc3d9f86d748f4db94f00, and am getting the following eval error:
```
trace: warning: `overrideScope'` (from `lib.makeScope`) has been renamed to `overrideScope`.
error:
       … while calling the 'head' builtin

         at /nix/store/rbkcv82pwkdfksh3qq3v5w0ha1nlzm84-source/lib/attrsets.nix:1541:11:

         1540|         || pred here (elemAt values 1) (head values) then
         1541|           head values
             |           ^
         1542|         else

       … while evaluating the attribute 'value'

         at /nix/store/rbkcv82pwkdfksh3qq3v5w0ha1nlzm84-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'mdDoc' missing

       at /nix/store/9613fxrf433y10fz18ccixj4zpmdibzq-source/modules/programs/rio.nix:11:21:

           10|     enable = lib.mkEnableOption null // {
           11|       description = lib.mdDoc ''
             |                     ^
           12|         Enable Rio, a terminal built to run everywhere, as a native desktop applications by
```

### Steps To Reproduce
n/a

### Expected behavior
eval to succeed

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@otavio 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.22-linuxkit, Ubuntu, 24.04 (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/bjv2qk3gg1iv69rbama3q9aprcp6d9wp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304849
