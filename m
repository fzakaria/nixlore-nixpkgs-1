From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles: add xen-guest profile
Date: Mon, 18 Dec 2023 18:52:35 +0000
Message-ID: <275239.c1861330707@nixpkgs.nixlore.dev>
In-Reply-To: <275239@nixpkgs.nixlore.dev>
References: <275239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275239#issuecomment-1861330707
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by booting a `NixOS 24.05.20231218.aa7f1ee` guest (kernel 6.6.7) running on a `XCP-ng 8.3.0 beta 1` host (based on Xen 4.13).

```bash
$ lsmod | grep xen
snd_xen_front          40960  0
xen_front_pgdir_shbuf    16384  1 snd_xen_front
snd_pcm               196608  6 snd_hda_codec_hdmi,snd_hda_intel,snd_usb_audio,snd_hda_codec,snd_xen_front,snd_hda_core
snd                   155648  20 snd_seq,snd_seq_device,snd_hda_codec_hdmi,snd_hwdep,snd_hda_intel,snd_usb_audio,snd_usbmidi_lib,snd_hda_codec,snd_timer,snd_xen_front,snd_pcm,snd_rawmidi
xen_tpmfront           16384  0
tpm                   102400  1 xen_tpmfront
xen_kbdfront           12288  0
xen_fbfront            20480  0
xen_wdt                12288  0
watchdog               40960  1 xen_wdt
xenfs                  12288  1
xen_privcmd            28672  1 xenfs
xen_netfront           49152  1
xen_blkfront           49152  3
```
