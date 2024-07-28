From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Sun, 28 Jul 2024 16:42:46 +0000
Message-ID: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sound system no longer works after an upgrade from `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.2580.194846768975` to `Linux 6.6.42, NixOS, 24.05 (Uakari), 24.05.3311.a1cc729dcbc3`

The `dmesg |grep -i audio` output of the old and new system are shown here:
```
#followings are common part
[    0.210944] audit: initializing netlink subsys (disabled)
[    0.210955] audit: type=2000 audit(1722183481.016:1): state=initialized audit_enabled=0 res=1
[    1.455593] systemd[1]: systemd 255.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
[    2.045734] systemd-journald[440]: Collecting audit messages is disabled.
[    3.942619] sof-audio-pci-intel-cnl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040380
[    3.947618] sof-audio-pci-intel-cnl 0000:00:1f.3: Digital mics found on Skylake+ platform, using SOF driver
[    3.947683] sof-audio-pci-intel-cnl 0000:00:1f.3: enabling device (0004 -> 0006)
[    3.950965] sof-audio-pci-intel-cnl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if 0x040380
[    5.156860] sof-audio-pci-intel-cnl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[    5.238026] sof-audio-pci-intel-cnl 0000:00:1f.3: use msi interrupt mode
[    5.290784] sof-audio-pci-intel-cnl 0000:00:1f.3: hda codecs found, mask 5
[    5.290790] sof-audio-pci-intel-cnl 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now
[    5.290803] sof-audio-pci-intel-cnl 0000:00:1f.3: DMICs detected in NHLT tables: 4
[    5.296414] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[    5.296421] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[    5.296439] sof-audio-pci-intel-cnl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[    5.408566] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[    5.408572] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[    5.428343] sof-audio-pci-intel-cnl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0
# the followings are the old normal system out :
[    5.474822] snd_hda_codec_realtek ehdaudio0D0: autoconfig for ALC285: line_outs=2 (0x14/0x17/0x0/0x0/0x0) type:speaker
[    5.474829] snd_hda_codec_realtek ehdaudio0D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
[    5.474832] snd_hda_codec_realtek ehdaudio0D0:    hp_outs=1 (0x21/0x0/0x0/0x0/0x0)
[    5.474834] snd_hda_codec_realtek ehdaudio0D0:    mono: mono_out=0x0
[    5.474835] snd_hda_codec_realtek ehdaudio0D0:    inputs:
[    5.474837] snd_hda_codec_realtek ehdaudio0D0:      Mic=0x19
# the followings are the new abnormal system out:
[    5.469744] sof-audio-pci-intel-cnl 0000:00:1f.3: error: source BUF2.1\xff\xff not found
[    5.470437] sof-audio-pci-intel-cnl 0000:00:1f.3: error: tplg component load failed -22
[    5.470487] sof-audio-pci-intel-cnl 0000:00:1f.3: error: failed to load DSP topology -22
[    5.470524] sof-audio-pci-intel-cnl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22
```
If `ls /dev/snd`
the old normal system outputs:
```bash
$> ls /dev/snd
by-path  controlC0  hwC0D0  hwC0D2  pcmC0D0c  pcmC0D0p  pcmC0D31p  pcmC0D3p  pcmC0D4p  pcmC0D5p  pcmC0D6c  pcmC0D7c  seq  timer
```
the new abnormal system outputs:
```bash
$> ls /dev/snd
seq  timer
```
the configuration about `pipewire` is
```nix
   services.pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      jack.enable = true;
      pulse.enable = true;
      wireplumber.enable = false;
    };
    security.rtkit.enable = true;
    hardware.pulseaudio.enable = false;
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. sudo nixos-rebuild boot --upgrade
2. reboot
3. The audio system not working now.

### Expected behavior
The audio system should work just like it works before the upgrading.

### Screenshots
If applicable, add screenshots to help explain your problem.

In the gnome settings, only a dummy output is shown:
![image](https://github.com/user-attachments/assets/101b6c5e-36fb-486d-8089-5f2368d1d6a8)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$sudo nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.05 (Uakari), 24.05.3311.a1cc729dcbc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - channels(astrojhgu): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
The hardware information:
```bash
$> sudo dmidecode | grep -A3 '^System Information' 
System Information
	Manufacturer: LENOVO
	Product Name: 20UBA002CD
	Version: ThinkPad X1 Yoga Gen 5
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330685
