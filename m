From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Tue, 30 Jul 2024 17:22:50 +0000
Message-ID: <330685.c2258846253@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2258846253
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected...

Maybe these observations help in finding a solution:

hwinfo about sound hardware
```
Hardware Class: sound
Model: "Intel Audio device"
Vendor: pci 0x8086 "Intel Corporation"
Device: pci 0x51ca 
SubVendor: pci 0x17aa "Lenovo"
SubDevice: pci 0x230e 
Revision: 0x01
Driver: "sof-audio-pci-intel-tgl"
Driver Modules: "snd_sof_pci_intel_tgl"
Config Status: cfg=new, avail=yes, need=no, active=unknown
```
possibly relevant lines from journal
```
sof-audio-pci-intel-tgl 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])                              
sof-audio-pci-intel-tgl 0000:00:1f.3: use msi interrupt mode                                                                        
sof-audio-pci-intel-tgl 0000:00:1f.3: hda codecs found, mask 5                                                                      
sof-audio-pci-intel-tgl 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now                                              
sof-audio-pci-intel-tgl 0000:00:1f.3: DMICs detected in NHLT tables: 2                                                              
sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864                                                            
sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0                                                     
sof-audio-pci-intel-tgl 0000:00:1f.3: unknown sof_ext_man header type 3 size 0x30                                                
sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware info: version 2:2:0-57864                                                         
sof-audio-pci-intel-tgl 0000:00:1f.3: Firmware: ABI 3:22:1 Kernel ABI 3:23:0                                                     
sof-audio-pci-intel-tgl 0000:00:1f.3: Topology: ABI 3:22:1 Kernel ABI 3:23:0                                                     
[85B blob data]                                                                                                                  
skl_hda_dsp_generic skl_hda_dsp_generic: ASoC: topology: add_route failed: -22                                                   
skl_hda_dsp_generic skl_hda_dsp_generic: ASoC: topology: could not load header: -22                                              
sof-audio-pci-intel-tgl 0000:00:1f.3: error: tplg component load failed -22                                                      
sof-audio-pci-intel-tgl 0000:00:1f.3: error: failed to load DSP topology -22                                                     
sof-audio-pci-intel-tgl 0000:00:1f.3: ASoC: error at snd_soc_component_probe on 0000:00:1f.3: -22                                
skl_hda_dsp_generic skl_hda_dsp_generic: ASoC: failed to instantiate card -22                                                    
skl_hda_dsp_generic: probe of skl_hda_dsp_generic failed with error -22                                                          
```
Bisection within nixpkgs repo identified https://github.com/NixOS/nixpkgs/commit/2ba267319c099b0f4ca31333a56234d5a8c3fa4f as the offending commit.

Bisection within stable kernel repo identified https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=ab5a6208b4d6872b1c6ecea1867940fc668cc76d as the root cause.

The commit message states that this one is a cherry-pick of https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=97ab304ecd95c0b1703ff8c8c3956dc6e2afe8e1 .  That one seems to be a security fixup: https://www.cve.org/CVERecord/?id=CVE-2024-41069 .

To check a possible link to the fireware version, I reverted https://github.com/NixOS/nixpkgs/commit/ee10d90d89e5f2eb02cbea04bafca2100f122ff5 on top of current `nixos-24.05`, but that did not have any effect, i.e., the bug is still present with the older `linux-firmware`.  While it is possible that there exists another, older firmware version that could fix the problem with the current kernels, this suggests that it's a kernel problem, not a firmware problem.
