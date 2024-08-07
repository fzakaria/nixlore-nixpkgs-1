From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 07 Aug 2024 23:51:05 +0000
Message-ID: <324911.c2274535776@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274535776
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The shell scripts used are horrible,

That's a bit mean. At least they're something I can actually understand and maintain.

> can we agreed on a consensus where we try to make the shell scripts used in nix to be POSIX-compatible (easier to read and maintain while getting the portability and bash will interpret them without issues) where we can and where we can't to use bash (ideally with shebang comment disabling the SC and explaining why) instead of randomly mixing both POSIX and bash syntaxes together? As the current code quality of these scripts is not good.. (volunteering to fix that)
Referencing: #133088 (long-term tracking to getting this issue managed)

I don't think I can use POSIX `sh` here, as I'm using a bunch of arrays to store the generation list. Obviously, wherever we can, we should fix the code quality issues. This also passes ShellCheck/ShellHarden.

> FWIW i would ideally like to see `writeShellApplication` with `runtimeEnv` parsing the nix-specific variables as shell variables that then opens a shell script e.g. how i handle that in NiXium https://github.com/NiXium-org/NiXium/tree/41a245009dc543c08ed7dd0b3be55958b6921167/tasks/administration/build since that will always enforce `shellcheck` on eval if there are any issues.

Why, exactly? Seems overengineered as I'm only parsing `config.boot.loader.efi.efiSysMountPoint`.

> Elaborate why do you need to parse these arguments to arbitrary EFI binaries?
> Beyond that it seems like a question for systemd devs to propose appropriate solution so that we are not making custom solutions where we don't have to make them (custom solutions are in general very costly to make, maintain and overall pain to handle considering how nix is dependent on systemd already anyway)

In an EFISTUB, `xen.efi` can receive the `-cfg=` argument, which is the relative path to a valid `xen.cfg`. `systemd-boot` cannot pass this argument to the Xen EFI binary. We need to do this because of everything I described here: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1690668208

TL;DR: The alternative would be making duplicate `xen.efi` kernels; one per generation.
PS: That's probably what we'll end up doing, but fancier! (see below)

> That to me seems as the most appealing solution from those proposed atm, would be great to have secureboot with xen.

Did you not see the "this takes 50MiB on your /boot partition" con?

I'm hoping that the third solution, where we build an UKI with just `xen.cfg` maintains the chain of trust.

### About the Third Solution

It works! We can make an UKI with just `xen.efi` and `xen.cfg`, and it boots without issue. The main con is that we must copy a new Xen EFI binary for not only each generation, but also for each specialisation and boot profile. Doesn't help that I have no idea how to handle garbage collection. This means the storage-limited ESPs will gradually fill up, 2.9MiB at a time.

#### About SecureBoot

Xen UKIs can be signed. The documentation details the signing of a full UKI, which even includes an XSM policy and CPU microcode. We can't do this here, as it'd mean we'd be copying a kernel, an initrd and the Xen UKI, which once again means storage constraints. My hope is that we can get away with just signing the slimmed down Xen UKI that just contains the EFI binary and the config file. Potential issues with this approach may stem from the fact Xen doesn't have any signature verification code by itself, which means I have no idea if the Lanzaboote-signed kernels will be verified when booting with Xen.

#### About `nix-collect-garbage`
I have no idea how to remove deleted Xen kernels/boot entries. All we need to do is delete the unused entries and run `bootctl cleanup`, but I don't know how to hook that to the garbage collection program.
