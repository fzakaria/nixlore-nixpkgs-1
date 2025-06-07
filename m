From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sat, 07 Jun 2025 04:50:45 +0000
Message-ID: <414593.c2951721822@nixpkgs.nixlore.dev>
In-Reply-To: <414593@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#issuecomment-2951721822
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown likely yes. It's my understanding that fwupdmgr modifies the UEFI boot list to set its entry to top priority on next boot if an update is performed (you can see this with `efibootmgr -v`.) I haven't actually seen a UEFI or systemd-boot entry for it on boot with a stock configuration. What's likely happening for you is that it's failing and moving on to the next boot entry extremely quickly.

I'm using `systemd-boot` and used the following in order to have a boot entry to test with. If this fails it stays on the screen and you'll be able to see an error if one exists.
```
 boot.loader = {
   systemd-boot = {
     enable = true;
     extraEntries = {
       "firmware-update.conf" = ''
         title Firmware Update
         efi /EFI/nixos/fwupdx64.efi
       '';
     };
   };
   efi.canTouchEfiVariables = true;
 };
```
