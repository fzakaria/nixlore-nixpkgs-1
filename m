From: "dacr" <dacr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decklink: enabling kernel module causes freezes in firefox + obs
Date: Thu, 30 May 2024 17:02:19 +0000
Message-ID: <283669.c2140280908@nixpkgs.nixlore.dev>
In-Reply-To: <283669@nixpkgs.nixlore.dev>
References: <283669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283669#issuecomment-2140280908
X-GitHub-Login: dacr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes there is relationship with audio, as soon as pulseaudio or pipewire is enabled then if I enable decklink while my blackmagic card is plugged, then all the sound system becomes unavailable !

boot logs contains **`BUG: kernel NULL pointer dereference`** :
```
mai 30 19:29:13 lanfeust kernel: BUG: kernel NULL pointer dereference, address: 0000000000000068
mai 30 19:29:13 lanfeust kernel: #PF: supervisor read access in kernel mode
mai 30 19:29:13 lanfeust kernel: #PF: error_code(0x0000) - not-present page
mai 30 19:29:13 lanfeust kernel: PGD 8000000111c43067 P4D 8000000111c43067 PUD 111c44067 PMD 0
mai 30 19:29:13 lanfeust kernel: Oops: 0000 [#1] PREEMPT SMP PTI
mai 30 19:29:13 lanfeust kernel: CPU: 2 PID: 1707 Comm: pulseaudio Tainted: P           O       6.1.91 #1-NixOS
mai 30 19:29:13 lanfeust kernel: Hardware name: System manufacturer System Product Name/PRIME X299-DELUXE, BIOS 3701 05/23/2022
mai 30 19:29:13 lanfeust kernel: RIP: 0010:_ZN20AudioOutputInterface16startAudioStreamEP27BlackmagicAudioOutputStreamP32BlackmagicAudioOutputStartParams+0x32/0x310 [blackmagic_io]
mai 30 19:29:13 lanfeust kernel: Code: e5 41 57 41 56 41 55 41 54 53 48 83 ec 48 44 8b 2a 41 8d 4d fe 83 f9 3e 77 19 49 b9 41 40 00 40 00 00 00 40 49 0f a3 c9 73 09 <0f> b6 4f 68 41 39 cd 76 15 48 83 c4 48 5b 41 5c 41 5d 41 5e 41 5f
mai 30 19:29:13 lanfeust kernel: RSP: 0018:ffffa978c2fc3db8 EFLAGS: 00010293
mai 30 19:29:13 lanfeust kernel: RAX: 00000000000003ea RBX: ffff9487ce979200 RCX: 0000000000000000
mai 30 19:29:13 lanfeust kernel: RDX: ffffa978c2fc3e40 RSI: ffff9487ce979268 RDI: 0000000000000000
mai 30 19:29:13 lanfeust kernel: RBP: ffffa978c2fc3e28 R08: ffff9487d22df8c8 R09: 4000000040004041
mai 30 19:29:13 lanfeust kernel: R10: ffffa978c2fc3ee8 R11: 0000000000000000 R12: 0000000000000002
mai 30 19:29:13 lanfeust kernel: R13: 0000000000000002 R14: ffff9487c5736b01 R15: 0000000000000000
mai 30 19:29:13 lanfeust kernel: FS:  00007f083f44b880(0000) GS:ffff94971ec80000(0000) knlGS:0000000000000000
mai 30 19:29:13 lanfeust kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
mai 30 19:29:13 lanfeust kernel: CR2: 0000000000000068 CR3: 0000000112b44002 CR4: 00000000003706e0
mai 30 19:29:13 lanfeust kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
mai 30 19:29:13 lanfeust kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
mai 30 19:29:13 lanfeust kernel: Call Trace:
mai 30 19:29:13 lanfeust kernel:  <TASK>
mai 30 19:29:13 lanfeust kernel:  ? __die_body.cold+0x1a/0x1f
mai 30 19:29:13 lanfeust kernel:  ? page_fault_oops+0xd2/0x2b0
mai 30 19:29:13 lanfeust kernel:  ? exc_page_fault+0x66/0x150
mai 30 19:29:13 lanfeust kernel:  ? asm_exc_page_fault+0x22/0x30
mai 30 19:29:13 lanfeust kernel:  ? _ZN20AudioOutputInterface16startAudioStreamEP27BlackmagicAudioOutputStreamP32BlackmagicAudioOutputStartParams+0x32/0x310 [blackmagic_io]
mai 30 19:29:13 lanfeust kernel:  ? bmio_audio_enable+0x64/0x120 [blackmagic_io]
mai 30 19:29:13 lanfeust kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xdd/0x140
mai 30 19:29:13 lanfeust kernel:  ? bmio_audio_prepare+0x7a/0x90 [snd_blackmagic_io]
mai 30 19:29:13 lanfeust kernel:  ? snd_pcm_do_prepare+0x26/0x40 [snd_pcm]
mai 30 19:29:13 lanfeust kernel:  ? snd_pcm_action_single+0x33/0x80 [snd_pcm]
mai 30 19:29:13 lanfeust kernel:  ? snd_pcm_action_nonatomic+0x95/0xa0 [snd_pcm]
mai 30 19:29:13 lanfeust kernel:  ? snd_pcm_ioctl+0x23/0x40 [snd_pcm]
mai 30 19:29:13 lanfeust kernel:  ? __x64_sys_ioctl+0x8d/0xd0
mai 30 19:29:13 lanfeust kernel:  ? do_syscall_64+0x34/0x80
mai 30 19:29:13 lanfeust kernel:  ? entry_SYSCALL_64_after_hwframe+0x6e/0xd8
mai 30 19:29:13 lanfeust kernel:  </TASK>
mai 30 19:29:13 lanfeust kernel: Modules linked in: nft_chain_nat xt_MASQUERADE nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype overlay af_packet ip6_tables xt_conntrack ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat msr nf_tables nfnetlink sch_fq_codel sn>
mai 30 19:29:13 lanfeust kernel:  snd_seq_device nvidia_modeset(PO) sha1_ssse3 snd_intel_sdw_acpi mac80211 mac_hid aesni_intel ecc wil6210 nvidia_uvm(PO) libaes crypto_simd cryptd snd_hda_codec rapl snd_hda_core intel_cstate blackmagic_io(PO) drm_kms_helper igb i2c_i801 snd_hwdep cfg80211 e100>
mai 30 19:29:13 lanfeust kernel:  firmware_class libata xhci_hcd nvme nvme_core usbcore scsi_mod crc32c_intel t10_pi crc64_rocksoft crc64 crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common scsi_common usb_common rtc_cmos dm_mod dax
mai 30 19:29:13 lanfeust kernel: CR2: 0000000000000068
mai 30 19:29:13 lanfeust kernel: ---[ end trace 0000000000000000 ]---
mai 30 19:29:13 lanfeust kernel: RIP: 0010:_ZN20AudioOutputInterface16startAudioStreamEP27BlackmagicAudioOutputStreamP32BlackmagicAudioOutputStartParams+0x32/0x310 [blackmagic_io]
mai 30 19:29:13 lanfeust kernel: Code: e5 41 57 41 56 41 55 41 54 53 48 83 ec 48 44 8b 2a 41 8d 4d fe 83 f9 3e 77 19 49 b9 41 40 00 40 00 00 00 40 49 0f a3 c9 73 09 <0f> b6 4f 68 41 39 cd 76 15 48 83 c4 48 5b 41 5c 41 5d 41 5e 41 5f
mai 30 19:29:13 lanfeust kernel: RSP: 0018:ffffa978c2fc3db8 EFLAGS: 00010293
mai 30 19:29:13 lanfeust kernel: RAX: 00000000000003ea RBX: ffff9487ce979200 RCX: 0000000000000000
mai 30 19:29:13 lanfeust kernel: RDX: ffffa978c2fc3e40 RSI: ffff9487ce979268 RDI: 0000000000000000
mai 30 19:29:13 lanfeust kernel: RBP: ffffa978c2fc3e28 R08: ffff9487d22df8c8 R09: 4000000040004041
mai 30 19:29:13 lanfeust kernel: R10: ffffa978c2fc3ee8 R11: 0000000000000000 R12: 0000000000000002
mai 30 19:29:13 lanfeust kernel: R13: 0000000000000002 R14: ffff9487c5736b01 R15: 0000000000000000
mai 30 19:29:13 lanfeust kernel: FS:  00007f083f44b880(0000) GS:ffff94971ec80000(0000) knlGS:0000000000000000
mai 30 19:29:13 lanfeust kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
mai 30 19:29:13 lanfeust kernel: CR2: 0000000000000068 CR3: 0000000112b44002 CR4: 00000000003706e0
mai 30 19:29:13 lanfeust kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
mai 30 19:29:13 lanfeust kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
mai 30 19:29:13 lanfeust kernel: note: pulseaudio[1707] exited with irqs disabled
mai 30 19:29:17 lanfeust dbus-daemon[1680]: [session uid=1000 pid=1680] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.5' (uid=1000 pid=1759 comm="pavucontrol" label="kernel")
mai 30 19:29:17 lanfeust systemd[1655]: Starting Virtual filesystem service...
mai 30 19:29:17 lanfeust dbus-daemon[1680]: [session uid=1000 pid=1680] Successfully activated service 'org.gtk.vfs.Daemon'
```
