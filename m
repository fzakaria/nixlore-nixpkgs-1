From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd does not manage hardware watchdog
Date: Mon, 06 Jan 2025 21:55:51 +0000
Message-ID: <370446.c2573996492@nixpkgs.nixlore.dev>
In-Reply-To: <370446@nixpkgs.nixlore.dev>
References: <370446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370446#issuecomment-2573996492
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an answer for the general case. For watchdog settings specifically, I'll make the case that they should be configured once and applied both to stage 1 and stage 2 systemd configs:

- `WatchdogDevice=` is hardware configuration.
- `RuntimeWatchdogSec=`, `RuntimeWatchdogPreSec=`, `RuntimeWatchdogPreGovernor=` configure a safety net against systemd or the kernel becoming non-responsive. That can happen in either stage 1 or stage 2. The configuration details mostly depend on your hardware and whether you want the watchdog enabled at all.
- `RebootWatchdogSec=` and `KExecWatchdogSec` aren't relevant to stage 1, but probably don't hurt to configure anyway.

It's not a problem if stage 1 and stage 2 can be configured separately (i.e. with separate options). But I think we should default to stage 1 following the stage 2 options, so that users aren't caught by surprise when initrd hangs without resetting. The question is whether stage 1 needs its own set of options at all.

---

If it does:

The settings are [currently mapped manually](https://github.com/NixOS/nixpkgs/blob/58f12ee8a64f3ec9c7982d1d8ed2ac322d845253/nixos/modules/system/boot/systemd.nix#L551-L562). So a good solution could be:

- `system.conf` get built from RFC0042-style settings attrs, with separate sets for stage 1 and stage 2
- `systemd.watchdog` options set the watchdog configs for both stage 1 and stage 2

---

If it doesn't, we can populate stage 1 `system.conf` using `systemd.watchdog` options. There's always `systemd.extraConfig` and `boot.initrd.systemd.extraConfig` as an escape hatch.
