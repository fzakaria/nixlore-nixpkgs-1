From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Sun, 20 Oct 2024 17:05:05 +0000
Message-ID: <309025.c2425126550@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2425126550
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke unstable-small eval:

```


Errors occurred at 2024-10-20 20:03:35.

{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.openssh.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.server-localhost-only.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.server-localhost-only.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.openssh.aarch64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.server-localhost-only.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.server-localhost-only.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.installer.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.installer.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.installer.simple.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.installer.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.installer.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.installer.separateBoot.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.installer.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.installer.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.installer.simpleUefiSystemdBoot.aarch64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.installer.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.installer.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
nixos.tests.installer.lvm.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while calling the 'deepSeq' builtin
         at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the option `nodes.installer.system.build.toplevel':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.installer.warnings':

       … while evaluating definitions from `/nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'AuthenticationMethods' missing
       at /nix/store/671fy1xkklx1q29zlx0iisrjbw7w7pnk-source/nixos/modules/services/networking/ssh/sshd.nix:557:79:
          556|       # no authentication methods other than public keys are configured
          557|       ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
             |                                                                               ^
          558|     ]) "services.openssh: no keys were set in `users.users.*.openssh.authorizedKeys` and `~/.ssh/authorized_keys` will be ignored";
 at /nix/store/9s2ld6icqcalp9c0a1kk88r1fj0nrdf4-hydra-perl-deps/lib/perl5/site_perl/5.38.2/Catalyst/Model/DBIC/Schema.pm line 526
```
