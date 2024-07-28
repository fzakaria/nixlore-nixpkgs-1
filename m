From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Sun, 28 Jul 2024 19:02:24 +0000
Message-ID: <330685.c2254612319@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2254612319
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just upgraded NixOS 24.05 and seeing the same thing on Lenovo IdeaPad 5 Pro. Dummy output only in `pavucontrol`.

```
# dmesg | fgrep -i audio
[   35.043643] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040100
[   35.043798] sof-audio-pci-intel-tgl 0000:00:1f.3: Digital mics found on Skylake+ platform, using SOF driver
[   35.043805] sof-audio-pci-intel-tgl 0000:00:1f.3: enabling device (0000 -> 0002)
[   35.044069] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if 0x040100
[   36.346624] sof-audio-pci-intel-tgl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[   36.400401] sof-audio-pci-intel-tgl 0000:00:1f.3: use msi interrupt mode
[   36.438915] sof-audio-pci-intel-tgl 0000:00:1f.3: hda codecs found, mask 5
[   36.438919] sof-audio-pci-intel-tgl 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now
[   36.438922] sof-audio-pci-intel-tgl 0000:00:1f.3: DMICs detected in NHLT tables: 2
[   36.444531] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[   36.444534] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[   36.444539] sof-audio-pci-intel-tgl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[   36.553796] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[   36.553798] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[   36.573385] sof-audio-pci-intel-tgl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0
[   36.573522] sof-audio-pci-intel-tgl 0000:00:1f.3: error: source EQIIR2.0@\xb2\x03 not found
[   36.573760] sof-audio-pci-intel-tgl 0000:00:1f.3: error: tplg component load failed -22
[   36.573808] sof-audio-pci-intel-tgl 0000:00:1f.3: error: failed to load DSP topology -22
[   36.573860] sof-audio-pci-intel-tgl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22
```

```
# sudo dmidecode | fgrep -A3 'System Information'
System Information
	Manufacturer: LENOVO
	Product Name: 82L3
	Version: IdeaPad 5 Pro 14ITL6
```
