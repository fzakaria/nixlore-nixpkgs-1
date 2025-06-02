From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: update to qt6
Date: Mon, 02 Jun 2025 13:41:34 +0000
Message-ID: <399668.c2930797121@nixpkgs.nixlore.dev>
In-Reply-To: <399668@nixpkgs.nixlore.dev>
References: <399668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399668#issuecomment-2930797121
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the `partition@partition` was in fact a problem with the packaging, now fixed. Testing with:

```
$ qemu-img create /path/to/foo.qcow2 40G
$ nix-build nixos/release-combined.nix -A nixos.iso_graphical.x86_64-linux
$ qemu-system-x86_64 -cdrom result/iso/nixos-graphical-*.iso -m 4096 -smp 8 -drive file=/path/to/foo.qcow2
(select 'Plasma')
```

I see some smaller problems:
* The warning/error icons for unsafe passwords look bad
* I cannot switch to an earlier phase using the menu on the left, only with the previous/next buttons
* The step where I select whether to include LibreOffice, not include LibreOffice or perform a minimal install is in the 'Unfree Software' category, which seems odd.
* The 'overview' page at the end was too big for the size of the window, I had to manually maximize the window to be able to continue

I haven't checked if those problems were already there earlier, to me they don't feel like showstoppers for dropping qt5 tbh. This produced a system that I could boot into just fine with:

```
$ qemu-system-x86_64 -m 4096 -smp 8 -drive file=/path/to/foo.qcow2
```
