From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/grub: generate BLS entries"
Date: Fri, 28 Feb 2025 20:48:22 +0000
Message-ID: <385879.c2691520736@nixpkgs.nixlore.dev>
In-Reply-To: <385879@nixpkgs.nixlore.dev>
References: <385879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385879#issuecomment-2691520736
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not re-using the same generator for all BLS entries generation has led to accidentally having diverging implementations.
> 
> I unfortunately don't see this as an option: the systemd-boot script is in python, grub one is in perl

I'm not sure I see what the issue would be with the languages in use here. If it's about the system closure size, isn't python already part of it?

Otherwise, and it's more of a tangent, when I was involved with NixOS, and part of bootloader discussions, pretty much this exact topic was brought up regarding bootspec and goals in its implementation. Part of the goals was indeed to detach the generation of entries from the installation of the bootloaders, so that the different schemes generating entries could be enabled, even without installing the bootloaders themselves.

(If you don't know what bootspec is, and I don't intend to be patronizing, NixOS is just so big, look at `/run/current-system/boot.json`. It's all of the structured data needed to generate boot entries for a generation.)

> and someone is attempting to rewrite it in rust.

Great. Though I'm not sure how this changes anything here.


> The implementations would probably differ anyway since GRUB can be both EFI or not.

BLS entries are not (intended to be) tied to the bootloader using them. So EFI or not shouldn't change anything regarding generating BLS entries. Or am I missing something?


> > The added BLS entries will be shown in the BLS entries menu, which may not be desirable when specifically configuring NixOS for GRUB usage.
> 
> Why not? Isn't that the point of these entries?

Mismatched expectations.

**Assuming a GRUB+EFI on “Wintel” platforms:**

The BLS specification assumes a single "namespace" for all entries (if you will allow the simplification). [The sorting semantics](https://uapi-group.org/specifications/specs/boot_loader_specification/#sorting) are not really great either.

So if a user is using `systemd-boot` to select between different operating systems, and relying on the GRUB support in NixOS to simplify it to a single entry in that menu, after this update the menu would be filled with unexpected entries, and may even push entries down, depending on how the sorting happens exactly.

**Assuming non-`systemd-boot` BLS support:**

Anything goes. A bootloader/platform firmware could be using those entries in preference over the EFI bootloader scheme. The BLS spec is pretty laissez-faire about this, since it's an implementation detail from their point of view.

**About BLS entries and GRUB**

There's also different BLS support implementations being made for GRUB, and I don't know if any of them is intended to be brought into upstream.

If it happens, I do not know how having both BLS and grub configuration would behave. This is not really an argument for or against, but something to consider. It might not match the expectations from the GRUB maintainers and developers that two bootloader configuration schemes would be used at the same time.

 - https://src.fedoraproject.org/rpms/grub2/tree/0c53016c97b7083b94c0986d1dbcfe782f6b98df (CTRL+F BLS)
 - https://github.com/endlessm/grub/blob/22484f8d7533afe7a0e175aed1b3fcfe035d84b2/grub-core/commands/blscfg.c
 - https://news.opensuse.org/2024/10/08/grub2-bls/

* * *

### Another option to move forward?

I don't know if I'm missing anything but I have had this thought:

If the goal here is to make `systemd kexec` work, would it work out for this use-case to add a discrete option, not tied to the bootloader, which would generate the entries under `/run/boot-loader-entries/`? (Without putting them in the `/boot` folder.)

 - https://github.com/systemd/systemd/blob/aaa5065d8fae1abd8a17c210fe3525bf22b8c10f/docs/ENVIRONMENT.md?plain=1#L233-L234

If I got the details right, since it wouldn't be tied to GRUB, it should allow using `systemd kexec` independent from the bootloading scheme. In theory, even schemes where NixOS is not “in control”.
