From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/icingaweb2: icingacli misses class ipl\I18n\GettextTranslator
Date: Fri, 19 Sep 2025 11:52:22 +0000
Message-ID: <380864.c3311904146@nixpkgs.nixlore.dev>
In-Reply-To: <380864@nixpkgs.nixlore.dev>
References: <380864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380864#issuecomment-3311904146
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the icingaweb2 module shows,

https://github.com/NixOS/nixpkgs/blob/d3cd6a18a41daa025f80d56fc45583b8e47eab13/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix#L189-L191

https://github.com/NixOS/nixpkgs/blob/d3cd6a18a41daa025f80d56fc45583b8e47eab13/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix#L212-L214

the icingaweb2 package pulls ipl and thirdparty from the ICINGAWEB_LIBDIR env var.

So that should also work for the CLI.

# PoC

## Before
```
[root@aklimov-nixos:~]# nix-shell -p icingaweb2

[nix-shell:~]# icingacli

Fatal error: Uncaught Error: Class "ipl\I18n\GettextTranslator" not found in /nix/store/zpvhpvabv8ch2m54v17laq58v5lac25f-icingaweb2-2.12.4/library/Icinga/Application/ApplicationBootstrap.php:676
...
```
```
[root@aklimov-nixos:~]# nix-shell -p icingaweb2 -p icingaweb2-ipl -p icingaweb2-thirdparty

[nix-shell:~]# icingacli

Fatal error: Uncaught Error: Class "ipl\I18n\GettextTranslator" not found in /nix/store/zpvhpvabv8ch2m54v17laq58v5lac25f-icingaweb2-2.12.4/library/Icinga/Application/ApplicationBootstrap.php:676
...
```
## After
```
[root@aklimov-nixos:~]# nix-shell -p icingaweb2

[nix-shell:~]# cd `mktemp -d`

[nix-shell:/tmp/nix-shell-98473-2728488553/tmp.KuInqcfW5H]# ln -vs "$(nix-build '<nixpkgs>' -A icingaweb2-ipl)" ipl
'ipl' -> '/nix/store/9qygibsyap74bb2vfjd69yi4l50gwhzn-icingaweb2-ipl-0.14.2'

[nix-shell:/tmp/nix-shell-98473-2728488553/tmp.KuInqcfW5H]# ln -vs "$(nix-build '<nixpkgs>' -A icingaweb2-thirdparty)" vendor
'vendor' -> '/nix/store/99swpndwnpxjnw7id3fqapk3hsj7jm4a-icingaweb2-thirdparty-0.12.1'

[nix-shell:/tmp/nix-shell-98473-2728488553/tmp.KuInqcfW5H]# ICINGAWEB_LIBDIR="$(pwd)" icingacli
USAGE: icingacli [module] <command> [action] [options]
...
```
