From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation: improve preSwitchChecks
Date: Fri, 24 Jan 2025 22:52:03 +0000
Message-ID: <375961.c2613547575@nixpkgs.nixlore.dev>
In-Reply-To: <375961@nixpkgs.nixlore.dev>
References: <375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375961#issuecomment-2613547575
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 113dbd79de4d1825a6cae69088c4f8db13744dbe `nixos/activation: improve preSwitchChecks` broke the system instantiation on systems where `contentAddressedByDefault` is enabled by default. The simple reproducer locally is:

```diff
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -72,6 +72,7 @@ let

     contentAddressedByDefault = mkMassRebuild {
       feature = "set `__contentAddressed` to true by default";
+      default = true;
     };

     allowAliases = mkOption {
```

Running:

```
$ nix-instantiate nixos -A system
error:
       … while calling the 'head' builtin
         at /tmp/nixpkgs/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /tmp/nixpkgs/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/tmp/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/tmp/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.preSwitchChecksScript':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `system.preSwitchChecksScript' is not of type `path in the Nix store'. Definition values:
       - In `/tmp/nixpkgs/nixos/modules/system/activation/pre-switch-check.nix': "/0zp3kfip3vypj8im8wr8w3yay8vid9gsghhnahc539gjj7y7js3s/bin/pre-switch-checks"
```

https://github.com/NixOS/nixpkgs/pull/214044 might have some pointers how unrealized `CA` path outputs could break the store path check when the context is thrown away.
