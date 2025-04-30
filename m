From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pipewire: No sound card is recognized
Date: Wed, 30 Apr 2025 08:53:10 +0000
Message-ID: <402999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402999
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The desktop is GDM+gnome on wayland.

When switching to the pipewire audio system, no sound card is recognized, and in the gnome settings for sound, the output device is blank. Even the hdmi output is missing.

![Image](https://github.com/user-attachments/assets/3ed52412-2ea8-42c1-b3cf-9124504a4fc1)

### Steps to reproduce

The pulseaudio is switched off:
```nix
pulseaudio = {
      enable = false; # pipewire is used
      support32Bit = true;
      systemWide = false;
      package = pkgs.pulseaudioFull;
      zeroconf.discovery.enable = true;
      #extraModules = [ pkgs.pulseaudio-modules-bt ];
      extraConfig = ''
        load-module module-alsa-sink device=hw:0,0 channels=4
        load-module module-alsa-source device=hw:0,7 channels=4
      '';
    }
```
And the pipewire is enabled:
```nix
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      jack.enable = true;
      pulse.enable = true;
      wireplumber.enable = false;
    };
```
Then
```bash
sudo nixos-rebuild boot && reboot
```
After the rebooting is finished, all settings about sound are missing.

The dmesg output:
```bash
$> sudo dmesg |grep audio
Place your finger on the fingerprint reader
[    4.028462] sof-audio-pci-intel-cnl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040380
[    4.028632] sof-audio-pci-intel-cnl 0000:00:1f.3: Digital mics found on Skylake+ platform, using SOF driver
[    4.028647] sof-audio-pci-intel-cnl 0000:00:1f.3: enabling device (0004 -> 0006)
[    4.029610] sof-audio-pci-intel-cnl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if 0x040380
[    5.301330] sof-audio-pci-intel-cnl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[    5.612199] sof-audio-pci-intel-cnl 0000:00:1f.3: use msi interrupt mode
[    5.705506] sof-audio-pci-intel-cnl 0000:00:1f.3: hda codecs found, mask 5
[    5.705514] sof-audio-pci-intel-cnl 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now
[    5.705522] sof-audio-pci-intel-cnl 0000:00:1f.3: DMICs detected in NHLT tables: 4
[    5.720477] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[    5.720482] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[    5.720489] sof-audio-pci-intel-cnl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[    5.832279] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[    5.832284] sof-audio-pci-intel-cnl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[    5.849732] sof-audio-pci-intel-cnl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0
[    5.876404] snd_hda_codec_realtek ehdaudio0D0: autoconfig for ALC285: line_outs=2 (0x14/0x17/0x0/0x0/0x0) type:speaker
[    5.876410] snd_hda_codec_realtek ehdaudio0D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
[    5.876413] snd_hda_codec_realtek ehdaudio0D0:    hp_outs=1 (0x21/0x0/0x0/0x0/0x0)
[    5.876416] snd_hda_codec_realtek ehdaudio0D0:    mono: mono_out=0x0
[    5.876418] snd_hda_codec_realtek ehdaudio0D0:    inputs:
[    5.876419] snd_hda_codec_realtek ehdaudio0D0:      Mic=0x19
```
```bash
sudo dmesg |grep -i sound                                                                                                     ✔  10055  16:43:14 
[    6.561815] input: sof-hda-dsp Mic as /devices/pci0000:00/0000:00:1f.3/skl_hda_dsp_generic/sound/card0/input26
[    6.561918] input: sof-hda-dsp Headphone as /devices/pci0000:00/0000:00:1f.3/skl_hda_dsp_generic/sound/card0/input27
[    6.562008] input: sof-hda-dsp HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:1f.3/skl_hda_dsp_generic/sound/card0/input28
[    6.562064] input: sof-hda-dsp HDMI/DP,pcm=4 as /devices/pci0000:00/0000:00:1f.3/skl_hda_dsp_generic/sound/card0/input29
[    6.562124] input: sof-hda-dsp HDMI/DP,pcm=5 as /devices/pci0000:00/0000:00:1f.3/skl_hda_dsp_generic/sound/card0/input30
```
The pipewire service state:
```bash
systemctl --user status pipewire.service                                                                                      ✔  10056  16:43:43 
● pipewire.service - PipeWire Multimedia Service
     Loaded: loaded (/etc/systemd/user/pipewire.service; linked-runtime; preset: ignored)
    Drop-In: /nix/store/hw0m9pl44kxa32fs5593lbvdndg59njg-user-units/pipewire.service.d
             └─overrides.conf
     Active: active (running) since Wed 2025-04-30 16:33:27 CST; 10min ago
 Invocation: a8dde978b9a0445f94071017f43a16b3
TriggeredBy: ● pipewire.socket
   Main PID: 3709 (pipewire)
      Tasks: 4 (limit: 18715)
     Memory: 3.1M (peak: 3.4M)
        CPU: 40ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/session.slice/pipewire.service
             └─3709 /nix/store/k6mc2jyhb3blfp16jj3z8lqpw4n5h09f-pipewire-1.2.7/bin/pipewire

Apr 30 16:33:27 x1yoga systemd[2774]: Started PipeWire Multimedia Service.
```
### Expected behaviour

The audio system should work normally.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Hardware information:
Manufacturer: LENOVO
        Product Name: 20UBA002CD
        Version: ThinkPad X1 Yoga Gen 5
```bash
$> lspci -vvv #this command is runned after I switch back to pulseaudio, and the audio system works normally.
00:1f.3 Audio device: Intel Corporation Comet Lake PCH-LP cAVS (prog-if 80)
        Subsystem: Lenovo Device 22be
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx+
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 64
        Interrupt: pin A routed to IRQ 175
        IOMMU group: 12
        Region 0: Memory at ea23c000 (64-bit, non-prefetchable) [size=16K]
        Region 4: Memory at ea000000 (64-bit, non-prefetchable) [size=1M]
        Capabilities: <access denied>
        Kernel driver in use: sof-audio-pci-intel-cnl
        Kernel modules: snd_hda_intel, snd_soc_skl, snd_sof_pci_intel_cnl
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.86, NixOS, 24.11 (Vicuna), 24.11.716868.60e405b241ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - channels(astrojhgu): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Kranzes

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402999
