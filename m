From: "yves-tutti" <yves-tutti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Mon, 29 Jul 2024 09:54:59 +0000
Message-ID: <330685.c2255497620@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2255497620
X-GitHub-Login: yves-tutti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on X1 Carbon Gen 10 (21CBCTO1WW)

kernel messages
```
[ 6426.737180] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if info 0x040380
[ 6426.737262] sof-audio-pci-intel-tgl 0000:00:1f.3: Digital mics found on Skylake+ platform, using SOF driver
[ 6426.737468] sof-audio-pci-intel-tgl 0000:00:1f.3: DSP detected with PCI class/subclass/prog-if 0x040380
[ 6426.737572] sof-audio-pci-intel-tgl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[ 6426.743024] sof-audio-pci-intel-tgl 0000:00:1f.3: use msi interrupt mode
[ 6426.756279] sof-audio-pci-intel-tgl 0000:00:1f.3: hda codecs found, mask 5
[ 6426.756282] sof-audio-pci-intel-tgl 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now
[ 6426.756285] sof-audio-pci-intel-tgl 0000:00:1f.3: DMICs detected in NHLT tables: 4
[ 6426.757223] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[ 6426.757225] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[ 6426.757228] sof-audio-pci-intel-tgl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30
[ 6426.873718] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864
[ 6426.873733] sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0
[ 6426.874968] sof-audio-pci-intel-tgl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0
[ 6426.875532] sof-audio-pci-intel-tgl 0000:00:1f.3: error: source BUF30.1\x1dİ\xd8Ùʋ\xa9\x89\x13\xb5\xd9\xf1\x19\xcd2G/I\x11\xff\x8c\x97\x17\xbe
                                                                                                                                                 \x806\xb6\xb2\xde\xe5\xf1\x99\xfc\xa4R!\xfaz\xd5`\xdbmlh\x083\xe8Q\xca\x11\xea\x11\xef?\x1e\x84	e\x14\xfc\xe2\x1dİ\xd8Ùʋ\xa9\x89\x13\xb5\xd9\xf1\x19\xcd2*P\x8ct>K\x07\x87\xd3eE\xdbs5lu\x8c\xf6\xb9A\x97\xe2Jʹ\x0f\x16\x88鯸\xa1(S\xca\x11\xea\x11\xef\xff\xf8u\xef\xb9\x1f\x0e\xee\\xb3\x85\xb0;\xe3\x1c\x0e˷:\x95\xc3\xcc\xddp\xc2*P\x8ct>K\x07\x87\xd3eE\xdbs5lu\x8c\xf6\xb9A\x97\xe2Jʹ\x0f\x16\x88鯸\xa1(_\xca\x11\xea\x11\xef\xbf\xf8u\xef\xb9\x1f\x0e\xee\\xb3\x85\xb0;\xe3\x1c\x0e˷:\x95\xc3\xcc\xddp\xc2\xc0G\x9b\x04 not found
[ 6426.875844] sof-audio-pci-intel-tgl 0000:00:1f.3: error: tplg component load failed -22
[ 6426.875855] sof-audio-pci-intel-tgl 0000:00:1f.3: error: failed to load DSP topology -22
[ 6426.875861] sof-audio-pci-intel-tgl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22
```
https://www.linuxquestions.org/questions/showthread.php?p=6516952#post6516952 suggests it's about wrong firmware version.

**Edit**: Moving to 6.10 (`boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_10;`) solves it, but also breaks `hardware.ipu6`.
