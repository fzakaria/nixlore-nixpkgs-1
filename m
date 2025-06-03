From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Tue, 03 Jun 2025 05:22:13 +0000
Message-ID: <413039.c2933484242@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-2933484242
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that on Nixpkgs, we already have mechanisms to generate an UKI[3](https://github.com/NixOS/nixpkgs/issues/413039#user-content-fn-3-5ac9179258c81ef610cdd9c6ffc9c984), and boot loaders like systemd-boot default to that.

No, no boot loaders in NixOS are using UKIs at all, let alone by default (unless you count Lanzaboote). The UKI module you linked to creates a separate derivation depending on `toplevel`; it would be an infinite recursion error if the systemd-boot module made that a dependency of `toplevel`. Not that the infinite recursion couldn't be fixed; I'm mainly using that to prove that we're definitely not using UKIs in the NixOS systemd-boot module. I'll get to *why* that is in a moment.

> You sure? I was using Lanzaboote AFAIK and it was using UKI (I could boot them using rEFInd

Lanzaboote is not using the upstream NixOS systemd-boot module. It implements its own systemd-boot module that does things completely differently. Also those technically are not UKIs (so the systemd folks have warned us) because they don't actually contain the kernel / initrd resources; just content-addressed pointers to them on the ESP.

---

Anyway there's very good reason that the systemd-boot module doesn't use UKIs and Limine shouldn't either. In order for a NixOS UKI to be directly bootable, it has to have the information about the specific NixOS system config that it should boot. Which means you need a different UKI for every single NixOS generation. This is *not* an acceptable cost because a UKI is at least 23MiB in size (often 2-3x larger), and one of those for every generation wastes an awful lot of space on `/boot`.

```
$ du -h --apparent-size $(nix-build ./nixos --arg configuration '{ fileSystems."/".device = "dummy"; boot.loader.grub.enable = false; }' -A config.system.build.uki)/nixos.efi
23M	/nix/store/xsyq0846g6idp4a8l72cjmqmn7xwcbp6-nixos.efi/nixos.efi
```

`systemd-stub` has some newer features called "addons" that are moving in the direction of addressing this but it's not useful for solving this problem yet. Specifically, it can load addons that are either specific to this UKI or global to all of them, and those addons can contain things like cmdline or initrd. Unfortunately, we actually need an M to N mapping where some UKIs load some addons; i.e. NixOS needs the addons to be neither global nor specific to one UKI. [There is a PR to do this as type 1 style boot entries for systemd-boot](https://github.com/systemd/systemd/pull/28057), but this leaves the realm of UKI entirely and relies specifically on a boot loader protocol. (It's also hard to verify a correct configuration for secure boot with that PR but I digress). Similarly, [there is a new concept of profiles](https://mastodon.social/@pid_eins/113431706149996315), but it has exactly the same problem as addons: You need a boot loader protocol to select between the profiles. I guess the advantage is that it can at least boot a *default* profile directly.

---

At the moment, I do not think UKIs are a good fit for NixOS. Lanzaboote gets around the problems in a somewhat unsatisfactory, but pleasantly simple way; it simply externalizes the boot components like the kernel and the initrd and creates a new stub for every generation with its own cmdline data. Those externalized components are sharable between stubs that need the same ones. The reason I consider this unsatisfactory is that it means having unnecessarily many copies of the stub binary (modulo cmdline data); one for every generation. It's very small (144K right now), but that's still a completely unnecessary duplication of binary code, and logically *requires* self-signing for every self-generated NixOS generation.

It's not a good fit. We shouldn't be advocating for it until more improvements are made IMO.
