From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Thu, 10 Oct 2024 11:18:42 +0000
Message-ID: <330685.c2404816838@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2404816838
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same problem and fixed it as [explained here](https://discourse.nixos.org/t/intel-tiger-lake-pro-audio-no-audio/40592?u=yajo) by adding:
> 
> ```nix
> {
>   boot.extraModprobeConfig =''
>     options snd-hda-intel dmic_detect=0
>   '';
> }
> ```

Doesn't help me. `dmic_detect` is deprecated
```
$ dmesg | grep snd
[    0.000000] Command line: initrd=\EFI\nixos\gsbihx2ywlrjlq3jjc2sfm6diyjqix49-initrd-linux-6.6.54-initrd.efi init=/nix/store/by1iw9lb41qpgx08l2wkl04ycsx85pvi-nixos-system-ls03064-24.05.5562.1bfbbbe5bbf8/init i915.enable_psr=0 snd-intel-dspcfg.dsp_driver=1 loglevel=4
[    0.054511] Kernel command line: initrd=\EFI\nixos\gsbihx2ywlrjlq3jjc2sfm6diyjqix49-initrd-linux-6.6.54-initrd.efi init=/nix/store/by1iw9lb41qpgx08l2wkl04ycsx85pvi-nixos-system-ls03064-24.05.5562.1bfbbbe5bbf8/init i915.enable_psr=0 snd-intel-dspcfg.dsp_driver=1 loglevel=4
[   37.804591] snd_hda_intel 0000:00:1f.3: dmic_detect option is deprecated, pass snd-intel-dspcfg.dsp_driver=1 option instead
[   37.804618] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[   37.804802] snd_hda_intel 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
```
