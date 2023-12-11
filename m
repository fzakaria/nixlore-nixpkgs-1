From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Mon, 11 Dec 2023 23:09:13 +0000
Message-ID: <262686.c1851039936@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1851039936
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upgrading to `nixos-23.11` I'm having issues that sound similar: if I run just
```
nixos-rebuild switch -I nixpkgs=/home/ben/code/nix/noether/nixpkgs
```
it works fine, but if I run
```
echo nixos-rebuild switch -I nixpkgs=/home/ben/code/nix/noether/nixpkgs | sudo bash
```
then it hangs after this:
```
$ sudo bash <<< "nixos-rebuild switch -I nixpkgs=/home/ben/code/nix/noether/nixpkgs"
building Nix...
building the system configuration...
```
until I ctrl-C it. Looking at `ps` while it is hanging, it does indeed seem to be `systemd-run`:
```
root       27378   27377  0 22:51 pts/4    00:00:00 /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash /nix/store/fpr71zwhdbnqmax2c898skbj8b6am5j4-nixos-rebuild/bin/nixos-rebuild switch -I nixpkgs=/home/ben/code/nix/noether/nixpkgs
root       27504   27378  0 22:51 pts/4    00:00:00 sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/rygglgvmsy3j98wkas1iyg7r0m789gi4-nixos-system-noether-23.11.git.781e2a9797ec/bin/switch-to-configuration switch
root       27505   27504  0 22:51 pts/7    00:00:00 sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/rygglgvmsy3j98wkas1iyg7r0m789gi4-nixos-system-noether-23.11.git.781e2a9797ec/bin/switch-to-configuration switch
root       27506   27505  0 22:51 pts/7    00:00:00 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/rygglgvmsy3j98wkas1iyg7r0m789gi4-nixos-system-noether-23.11.git.781e2a9797ec/bin/switch-to-configuration switch
```
and indeed `echo "NIXOS_SWITCH_USE_DIRTY_ENV=true nixos-rebuild switch -I nixpkgs=/home/ben/code/nix/noether/nixpkgs" | sudo bash` completes just fine.

(I assume the fact that I'm passing in a different nixpkgs with `-I` is irrelevant, but I'm including it just in case; in my real use case the stdin I feed to `sudo bash` is more interesting, this is just a minimal reproduction)

I have an effective workaround for my case (just running commands in `sudo` one-by-one, instead of feeding a script on stdin to `sudo bash`, which I guess means that there is a pty available) but happy to help debug if necessary.
