From: "yazoink" <yazoink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio no longer working after update
Date: Wed, 02 Apr 2025 06:08:01 +0000
Message-ID: <395383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395383
X-GitHub-Login: yazoink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my system (nixpkgs unstable) there is now no audio. My devices all appear fine in pavucontrol and the visualizer thing moves when I attempt to play something but no sound actually plays.

I use a DAC connected via USB but also tried plugging headphones directly into my PC's headphone jack which made no difference.

Also tried downgrading the kernel to the stable version with no luck.

`sudo dmesg |grep -i audio` outputs:
```
[    9.571916] snd_hda_intel 0000:2d:00.1: Handle vga_switcheroo audio client
[    9.586709] snd_hda_intel 0000:2d:00.1: bound 0000:2d:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
[    9.597201] snd_hda_codec_realtek hdaudioC1D0: autoconfig for ALC897: line_outs=1 (0x14/0x0/0x0/0x0/0x0) type:line
[    9.597205] snd_hda_codec_realtek hdaudioC1D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
[    9.597207] snd_hda_codec_realtek hdaudioC1D0:    hp_outs=1 (0x1b/0x0/0x0/0x0/0x0)
[    9.597209] snd_hda_codec_realtek hdaudioC1D0:    mono: mono_out=0x0
[    9.597210] snd_hda_codec_realtek hdaudioC1D0:    inputs:
[    9.597212] snd_hda_codec_realtek hdaudioC1D0:      Rear Mic=0x18
[    9.597214] snd_hda_codec_realtek hdaudioC1D0:      Front Mic=0x19
[    9.597215] snd_hda_codec_realtek hdaudioC1D0:      Line=0x1a
[    9.610332] input: HD-Audio Generic Rear Mic as /devices/pci0000:00/0000:00:08.1/0000:2f:00.4/sound/card1/input23
[    9.619540] input: HD-Audio Generic Front Mic as /devices/pci0000:00/0000:00:08.1/0000:2f:00.4/sound/card1/input24
[    9.619771] input: HD-Audio Generic Line as /devices/pci0000:00/0000:00:08.1/0000:2f:00.4/sound/card1/input25
[    9.620008] input: HD-Audio Generic Line Out as /devices/pci0000:00/0000:00:08.1/0000:2f:00.4/sound/card1/input26
[    9.620233] input: HD-Audio Generic Front Headphone as /devices/pci0000:00/0000:00:08.1/0000:2f:00.4/sound/card1/input27
[   10.008003] usbcore: registered new interface driver snd-usb-audio
```

`lspci | grep -i audio`:
```
2d:00.1 Audio device: Advanced Micro Devices, Inc. [AMD/ATI] Navi 21/23 HDMI/DP Audio Controller
2f:00.4 Audio device: Advanced Micro Devices, Inc. [AMD] Starship/Matisse HD Audio Controller
```

``aplay -l``:
```
**** List of PLAYBACK Hardware Devices ****
card 0: HDMI [HDA ATI HDMI], device 3: HDMI 0 [HDMI 0]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA ATI HDMI], device 7: HDMI 1 [HDMI 1]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA ATI HDMI], device 8: HDMI 2 [HDMI 2]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA ATI HDMI], device 9: HDMI 3 [DELL U2715H]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 0: HDMI [HDA ATI HDMI], device 10: HDMI 4 [HDMI 4]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 1: Generic [HD-Audio Generic], device 0: ALC897 Analog [ALC897 Analog]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 2: Set [C-Media USB Headphone Set], device 0: USB Audio [USB Audio]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
card 3: AT9934USB [AT9934USB], device 0: USB Audio [USB Audio]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
```

[My config](https://github.com/yazoink/nixos/blob/main/modules/nixos/features/audio/default.nix).

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395383
