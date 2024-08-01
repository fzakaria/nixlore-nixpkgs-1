From: "leNEKO" <leNEKO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Thu, 01 Aug 2024 21:27:07 +0000
Message-ID: <330685.c2264037304@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2264037304
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here

```shell
sudo nix run nixpkgs#dmidecode | fgrep -A3 'System Information'
System Information
	Manufacturer: Dell Inc.
	Product Name: XPS 9320
	Version: Not Specified
```

```shell
[   57.479157] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040100
[   57.484159] sof-audio-pci-intel-tgl 0000:00:1f.3: SoundWire enabled on CannonLake+ platform, using SOF driver
[   57.484201] sof-audio-pci-intel-tgl 0000:00:1f.3: enabling device (0000 -> 0002)
[   57.484521] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if 0x040100
[   58.754487] sof-audio-pci-intel-tgl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[   58.813726] sof-audio-pci-intel-tgl 0000:00:1f.3: use msi interrupt mode
[   58.841257] sof-audio-pci-intel-tgl 0000:00:1f.3: hda codecs found, mask 4
[   58.845633] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[   58.845639] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[   58.845648] sof-audio-pci-intel-tgl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[   58.959642] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[   58.959650] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[   58.986355] sof-audio-pci-intel-tgl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0
[   58.986541] sof-audio-pci-intel-tgl 0000:00:1f.3: error: sink BUF3.0\xff\xffP}\x06\x88\xff\xff\xff\xfft}\x06\x88\xff\xff\xff\xff\x80}\x06\x88\xff\xff\xff\xff\x9c}\x06\x88\xff\xff\xff\xff\xa8}\x06\x88\xff\xff\xff\xff\xb4}\x06\x88\xff\xff\xff\xffg\xed\x19\xb6\x145\xc8\xd8\xcc}\x06\x88\xff\xff\xff\xff not found
[   58.986650] sof_sdw sof_sdw: ASoC: topology: add_route failed: -22
[   58.986694] sof_sdw sof_sdw: ASoC: topology: could not load header: -22
[   58.986930] sof-audio-pci-intel-tgl 0000:00:1f.3: error: tplg component load failed -22
[   58.987006] sof-audio-pci-intel-tgl 0000:00:1f.3: error: failed to load DSP topology -22
[   58.987063] sof-audio-pci-intel-tgl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22
[   58.987220] sof_sdw sof_sdw: ASoC: failed to instantiate card -22
[   58.987425] sof_sdw sof_sdw: snd_soc_register_card failed -22
[   58.987473] sof_sdw: probe of sof_sdw failed with error -22
```

The @yves-tutti proposed patches fix the issue as well (https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259307241)
